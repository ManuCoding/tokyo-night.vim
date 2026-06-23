# tokyo-night.vim

Vim port of the [Tokyo Night](https://github.com/tokyo-night/tokyo-night-vscode-theme) color scheme by [enkia](https://github.com/enkia).

## But wait... there's already [tokyonight-vim](https://github.com/ghifarit53/tokyonight-vim)

Yep, except after testing the (now archived) theme, I found that it had less blue/purple accents than the original.
This project is an attempt at following the [original spec](https://github.com/tokyo-night/tokyo-night-vscode-theme/#color-palette) more closely.

# Configuration

The theme can be set to a transparent background (if your terminal supports it)
```vim
let g:tokyo_transparent = 1
```

There's currently the `'night'` and `'storm'` styles available (default: `'night'`)
```vim
let g:tokyo_style = 'storm'
```
