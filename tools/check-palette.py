#!/usr/bin/env python3
"""Check the selector contract in Chirpy's compressed production CSS."""
import re
import sys
from pathlib import Path

css = Path(sys.argv[1]).read_text()
rules = re.findall(r'([^{}]+)\{([^{}]+)\}', css)
fallback = ':root:not([data-bs-theme])'
roots = [':root[data-bs-theme=light]', ':root[data-bs-theme=dark]', fallback, fallback]

# Equal selectors in source order let the palette win, including OS defaults.
palette = [i for i, (_, body) in enumerate(rules) if '--accent:' in body]
if not palette:
    sys.exit('FAIL: missing palette (--accent)')
theme = [i for i, (_, body) in enumerate(rules) if '--main-bg:' in body]
for name, indices in [('Chirpy', theme), ('palette', palette)]:
    selectors = [rules[i][0] for i in indices]
    if selectors != roots:
        sys.exit(f'FAIL: unexpected {name} theme selectors: {selectors}')
for mode in ('light', 'dark'):
    if css.count('@media(prefers-color-scheme: ' + mode + '){' + fallback + '{') != 2:
        sys.exit(f'FAIL: check the {mode} system preference rules')
links = [i for i, (_, body) in enumerate(rules) if '--link-color:' in body]
if links != theme + palette or theme[-1] >= palette[0]:
    sys.exit('FAIL: unexpected link color rules or palette order')
for i in palette:
    if '--link-color: var(--accent)' not in rules[i][1]:
        sys.exit('FAIL: palette links must use the accent')

# Chirpy's copy button deliberately uses a neutral background and white icon.
reviewed = {'.code-header button:not([timeout]):hover',
            '.code-header button:not([timeout]):hover i'}
overrides = {s for group, body in rules[palette[0]:] if 'color:var(' in body
             for s in group.split(',')}
literal = re.compile(
    r'#[0-9a-fA-F]{3}|(?:rgb|hsl|oklch)a?\('
    r'|(?:^|;)(?:[\w-]*color|background):\s*(?!inherit|none|transparent)[a-z]+(?:;|$| !important)'
)
for group, body in rules[:palette[0]]:
    if ':hover' in group and literal.search(body):
        for selector in group.split(','):
            if selector not in reviewed | overrides:
                sys.exit(f'FAIL: unreviewed hard-coded hover color on {selector}')

print('OK: Chirpy and palette selectors, link colors and hover overrides')
