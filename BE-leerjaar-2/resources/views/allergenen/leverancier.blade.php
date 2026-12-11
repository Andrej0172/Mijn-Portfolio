<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Overzicht leverancier gegevens') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">

                    <p class="mb-4 text-sm text-gray-600">
                        {{ __('Leveranciergegevens van het product') }}
                        <span class="font-semibold">{{ $product->Naam }}</span>.
                    </p>

                    @if ($leverancier === null)
                        <p class="text-gray-500">{{ __('Er is geen leverancier bekend voor dit product.') }}</p>
                    @else
                        @php
                            // Geen adres bekend wanneer de leverancier geen Contact heeft
                            // (ContactId IS NULL -> adreskolommen zijn NULL).
                            $heeftAdres = ! empty($leverancier->Stad) || ! empty($leverancier->Straat);
                        @endphp

                        <div class="overflow-x-auto">
                            <table class="min-w-full divide-y divide-gray-200 text-sm">
                                <thead class="bg-gray-50">
                                    <tr>
                                        <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Naam leverancier') }}</th>
                                        <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Contactpersoon') }}</th>
                                        <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Mobiel') }}</th>
                                        <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Stad') }}</th>
                                        <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Straat') }}</th>
                                        <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">{{ __('Huisnummer') }}</th>
                                    </tr>
                                </thead>
                                <tbody class="bg-white">
                                    <tr>
                                        <td class="px-4 py-3 whitespace-nowrap font-medium text-gray-900">{{ $leverancier->LeverancierNaam }}</td>
                                        <td class="px-4 py-3 whitespace-nowrap text-gray-700">{{ $leverancier->ContactPersoon }}</td>
                                        <td class="px-4 py-3 whitespace-nowrap text-gray-700">{{ $leverancier->Mobiel }}</td>

                                        @if ($heeftAdres)
                                            <td class="px-4 py-3 whitespace-nowrap text-gray-700">{{ $leverancier->Stad }}</td>
                                            <td class="px-4 py-3 whitespace-nowrap text-gray-700">{{ $leverancier->Straat }}</td>
                                            <td class="px-4 py-3 whitespace-nowrap text-gray-700">{{ $leverancier->Huisnummer }}</td>
                                        @else
                                            {{-- Scenario_03 (Wireframe-04): geen adresgegevens. --}}
                                            <td colspan="3" class="px-4 py-3 text-gray-500 italic">
                                                {{ __('Er zijn geen adresgegevens bekend') }}
                                            </td>
                                        @endif
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    @endif

                    <div class="mt-6">
                        <a href="{{ route('allergenen.overzicht') }}"
                           class="inline-flex items-center px-4 py-2 bg-gray-800 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700">
                            {{ __('Terug naar Overzicht Allergenen') }}
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</x-app-layout>
