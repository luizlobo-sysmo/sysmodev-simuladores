import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
export default defineConfig({
  plugins: [react()],
  build: {
    // O site vai dentro do jar: o Quarkus serve o META-INF/resources na 5001, e o
    // Painel roda o jar - ver build.cmd. O server abaixo so vale no npm run dev. Fora do git.
    outDir: '../backend/src/main/resources/META-INF/resources',
    emptyOutDir: true,
  },
  server: {
    port: 8001,
    proxy: {
      '/api': {
        target: 'http://localhost:5001',
        changeOrigin: true,
      },
    },
  },
});
