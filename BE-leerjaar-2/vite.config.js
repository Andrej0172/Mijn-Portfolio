import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';

export default defineConfig({
    plugins: [
        laravel({
            input: ['resources/css/app.css', 'resources/js/app.js'],
            refresh: true,
        }),
    ],
    // Vaste IPv4-host, zodat elke browser de dev-server bereikt
    // (anders wordt het soms http://[::1]:5173 en laadt de CSS niet).
    server: {
        host: '127.0.0.1',
    },
});
