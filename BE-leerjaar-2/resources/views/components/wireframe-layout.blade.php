@props(['titel'])

{{-- Layout voor de schermen van user story 01 (wireframe-01 t/m 04):
     de navigatiebalk van de site, daaronder alleen de titel en de inhoud
     uit de wireframe. --}}
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="csrf-token" content="{{ csrf_token() }}">

        <title>{{ $titel }} - {{ config('app.name', 'Jamin') }}</title>

        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=figtree:400,500,600&display=swap" rel="stylesheet" />

        @vite(['resources/css/app.css', 'resources/js/app.js'])
    </head>
    <body class="font-sans antialiased bg-gray-100">
        @include('layouts.navigation')

        <main class="mx-auto max-w-4xl px-4 py-10">
            <div class="bg-white p-8 shadow-sm sm:rounded-lg">
                <h1 class="mb-6 text-2xl text-gray-900 underline underline-offset-4">{{ $titel }}</h1>

                {{ $slot }}
            </div>
        </main>
    </body>
</html>
