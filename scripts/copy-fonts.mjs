// Copies the few self-hosted font files the page uses into public/fonts.
// No Google Fonts requests: the app must work offline.
import { copyFileSync, mkdirSync } from 'node:fs';

const files = [
  ['@fontsource/plus-jakarta-sans', 'plus-jakarta-sans-latin-500-normal.woff2'],
  ['@fontsource/plus-jakarta-sans', 'plus-jakarta-sans-latin-700-normal.woff2'],
  ['@fontsource/plus-jakarta-sans', 'plus-jakarta-sans-latin-800-normal.woff2'],
  ['@fontsource/inter', 'inter-latin-400-normal.woff2'],
  ['@fontsource/inter', 'inter-latin-700-normal.woff2'],
];

mkdirSync('public/fonts', { recursive: true });
for (const [pkg, file] of files) {
  copyFileSync(`node_modules/${pkg}/files/${file}`, `public/fonts/${file}`);
}
console.log(`Copied ${files.length} font files to public/fonts`);
