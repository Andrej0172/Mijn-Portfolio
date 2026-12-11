<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Overzicht Allergenen') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">

                    <p class="mb-4 text-sm text-gray-600">
                        {{ __('De producten die een allergeen bevatten, gesorteerd op productnaam. Kies een allergeen en klik op "Maak selectie" om te filteren. Via het vraagteken zie je de leverancier.') }}
                    </p>

                    {{-- Keuzelijst + knop "Maak selectie" (scenario_01). --}}
                    <form method="GET" action="{{ route('allergenen.overzicht') }}"
                          class="mb-6 flex flex-wrap items-end gap-3">
                        <div>
                            <label for="allergeen" class="block text-sm font-medium text-gray-700">
                                {{ __('Allergeen') }}
                            </label>
                            <select name="allergeen" id="allergeen"
                                    class="mt-1 rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500">
                                <option value="">{{ __('Alle allergenen') }}</option>
                                @foreach ($allergenen as $allergeen)
                                    <option value="{{ $allergeen->Id }}"
                                        @selected($gekozenAllergeen === (int) $allergeen->Id)>
                                        {{ $allergeen->Naam }}
                                    </option>
                                @endforeach
                            </select>
                        </div>

                        <button type="submit"
                                class="inline-flex items-center px-4 py-2 bg-gray-800 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700 focus:bg-gray-700 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2 active:bg-gray-900">
                            {{ __('Maak selectie') }}
                        </button>
                    </form>

                    <div class="overflow-x-auto">
                        <table class="min-w-full divide-y divide-gray-200 text-sm">
                            <thead class="bg-gray-50">
                                <tr>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Naam product') }}</th>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Naam allergeen') }}</th>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Omschrijving') }}</th>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Aantal aanwezig') }}</th>
                                    <th scope="col" class="px-4 py-3 text-center font-semibold text-gray-700">{{ __('Info') }}</th>
                                </tr>
                            </thead>

                            <tbody class="divide-y divide-gray-200 bg-white">
                                @forelse ($regels as $regel)
                                    <tr class="hover:bg-gray-50">
                                        <td class="px-4 py-3 whitespace-nowrap font-medium text-gray-900">{{ $regel->ProductNaam }}</td>
                                        <td class="px-4 py-3 whitespace-nowrap text-gray-700">{{ $regel->AllergeenNaam }}</td>
                                        <td class="px-4 py-3 text-gray-700">{{ $regel->AllergeenOmschrijving }}</td>
                                        <td class="px-4 py-3 whitespace-nowrap text-gray-900">
                                            {{ $regel->AantalAanwezig ?? __('Onbekend') }}
                                        </td>
                                        <td class="px-4 py-3 text-center">
                                            <a href="{{ route('allergenen.leverancier', $regel->ProductId) }}"
                                               title="{{ __('Toon leverancier van') }} {{ $regel->ProductNaam }}"
                                               aria-label="{{ __('Toon leverancier van') }} {{ $regel->ProductNaam }}"
                                               class="inline-flex items-center justify-center w-7 h-7 rounded-full border border-blue-600 font-semibold text-blue-600 hover:bg-blue-600 hover:text-white">
                                                ?
                                            </a>
                                        </td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="5" class="px-4 py-6 text-center text-gray-500">
                                            {{ __('Er zijn geen producten met dit allergeen gevonden.') }}
                                        </td>
                                    </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>

                    {{-- Server-side paginering (max 4 per pagina). De links houden het
                         gekozen allergeen vast zodat het filter blijft staan. --}}
                    @php
                        $queryVoor = fn ($pagina) => array_filter([
                            'allergeen' => $gekozenAllergeen,
                            'pagina' => $pagina,
                        ]);
                    @endphp
                    <nav class="mt-4 flex flex-wrap items-center justify-between gap-2 text-sm" aria-label="{{ __('Paginering') }}">
                        <p class="text-gray-600">
                            {{ __('Record :van t/m :tot van :totaal', [
                                'van' => $paginering->eersteRecord(),
                                'tot' => $paginering->laatsteRecord(),
                                'totaal' => $paginering->totaal(),
                            ]) }}
                        </p>

                        <ul class="inline-flex items-center gap-1">
                            <li>
                                @if ($paginering->heeftVorige())
                                    <a href="{{ route('allergenen.overzicht', $queryVoor($paginering->huidigePagina() - 1)) }}"
                                       class="rounded-md border border-gray-300 px-3 py-1 text-gray-700 hover:bg-gray-100">&laquo; {{ __('Vorige') }}</a>
                                @else
                                    <span class="rounded-md border border-gray-200 px-3 py-1 text-gray-400">&laquo; {{ __('Vorige') }}</span>
                                @endif
                            </li>

                            @foreach ($paginering->paginas() as $pagina)
                                <li>
                                    @if ($pagina === $paginering->huidigePagina())
                                        <span aria-current="page"
                                              class="rounded-md border border-gray-800 bg-gray-800 px-3 py-1 font-semibold text-white">{{ $pagina }}</span>
                                    @else
                                        <a href="{{ route('allergenen.overzicht', $queryVoor($pagina)) }}"
                                           class="rounded-md border border-gray-300 px-3 py-1 text-gray-700 hover:bg-gray-100">{{ $pagina }}</a>
                                    @endif
                                </li>
                            @endforeach

                            <li>
                                @if ($paginering->heeftVolgende())
                                    <a href="{{ route('allergenen.overzicht', $queryVoor($paginering->huidigePagina() + 1)) }}"
                                       class="rounded-md border border-gray-300 px-3 py-1 text-gray-700 hover:bg-gray-100">{{ __('Volgende') }} &raquo;</a>
                                @else
                                    <span class="rounded-md border border-gray-200 px-3 py-1 text-gray-400">{{ __('Volgende') }} &raquo;</span>
                                @endif
                            </li>
                        </ul>
                    </nav>

                    <div class="mt-6">
                        <a href="{{ route('dashboard') }}"
                           class="inline-flex items-center px-4 py-2 bg-gray-800 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700">
                            {{ __('Home') }}
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</x-app-layout>
