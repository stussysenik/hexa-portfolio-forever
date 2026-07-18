import { defineConfig } from 'vite';
import haxe from 'vite-plugin-haxe';
import UnoCSS from 'unocss/vite';

export default defineConfig({
  plugins: [UnoCSS(), haxe()]
});
