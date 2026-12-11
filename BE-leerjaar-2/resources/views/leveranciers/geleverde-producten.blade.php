<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Geleverde producten') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">

                    @if (session('status'))
                        <div class="mb-4 rounded-md border border-green-300 bg-green-50 p-4 text-sm text-green-900" role="alert">
                            {{ session('status') }}
                        </div>
                    @endif

                    {{-- Gegevens van het bedrijf bovenaan (Wireframe-02 en Wireframe-03). --}}
                    <div class="mb-4 flex flex-wrap items-baseline gap-x-6 gap-y-1">
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Naam leverancier') }}:</span>
                            <span class="font-medium text-gray-900">{{ $leverancier->Naam }}</span>
                        </div>
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Contactpersoon') }}:</span>
                            <span class="font-medium text-gray-900">{{ $leverancier->ContactPersoon }}</span>
                        </div>
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Leveranciernummer') }}:</span>
                            <span class="font-medium text-gray-900">{{ $leverancier->LeverancierNummer }}</span>
                        </div>
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Mobiel') }}:</span>
                            <span class="font-medium text-gray-900">{{ $leverancier->Mobiel }}</span>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="min-w-full divide-y divide-gray-200 text-sm">
                            <thead class="bg-gray-50">
                                <tr>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">
                                        {{ __('Naam product') }}
                                    </th>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">
                                        {{ __('Aantal in Magazijn') }}
                                    </th>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">
                                        {{ __('Verpakkingseenheid') }}
                                    </th>
                                    <th scope="col" class="px-4 py-3 text-left font-semibold text-gray-700">
                                        {{ __('Laatste levering') }}
                                    </th>
                                    <th scope="col" class="px-4 py-3 text-center font-semibold text-gray-700">
                                        {{ __('Nieuwe levering') }}
                                    </th>
                                </tr>
                            </thead>

                            <tbody class="divide-y divide-gray-200 bg-white">
                                @forelse ($producten as $product)
                                    <tr class="hover:bg-gray-50">
                                        <td class="px-4 py-3 whitespace-nowrap font-medium text-gray-900">
                                            {{ $product->naam() }}
                                        </td>
                                        <td class="px-4 py-3 whitespace-nowrap text-gray-700">
                                            {{ $product->aantalInMagazijn() }}
                                        </td>
                                        <td class="px-4 py-3 whitespace-nowrap text-gray-700">
                                            {{ $product->verpakkingsEenheid() }}
                                        </td>
                                        <td class="px-4 py-3 whitespace-nowrap text-gray-700">
                                            {{ $product->laatsteLevering() }}
                                        </td>
                                        <td class="px-4 py-3 text-center">
                                            <a href="{{ route('levering.product', [
                                                    'leverancier' => $leverancier->Id,
                                                    'product'     => $product->productId(),
                                                ]) }}"
                                               title="{{ __('Nieuwe levering toevoegen voor') }} {{ $product->naam() }}"
                                               aria-label="{{ __('Nieuwe levering toevoegen voor') }} {{ $product->naam() }}"
                                               class="inline-flex text-blue-600 hover:text-blue-800">
                                                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24"
                                                     stroke-width="1.5" stroke="currentColor" class="w-6 h-6" aria-hidden="true">
                                                    <path stroke-linecap="round" stroke-linejoin="round"
                                                          d="M12 4.5v15m7.5-7.5h-15" />
                                                </svg>
                                            </a>
                                        </td>
                                    </tr>
                                @empty
                                    {{-- Wireframe-03 / scenario 02 van user story 01. --}}
                                    <tr>
                                        <td colspan="5" class="px-4 py-6 text-center text-gray-700">
                                            {{ __('Dit bedrijf heeft tot nu toe geen producten geleverd aan Jamin') }}
                                        </td>
                                    </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>

                    @if (count($producten) === 0)
                        {{-- Na 3 seconden automatisch terug naar het overzicht leveranciers. --}}
                        <script>
                            setTimeout(function () {
                                window.location.href = @json(route('leverancier.overzicht'));
                            }, 3000);
                        </script>
                    @endif

                    <div class="mt-6 flex flex-wrap gap-3">
                        <a href="{{ route('leverancier.overzicht') }}"
                           class="inline-flex items-center px-4 py-2 bg-gray-800 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700 focus:bg-gray-700 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2 active:bg-gray-900">
                            {{ __('Terug') }}
                        </a>

                        <a href="{{ url('/') }}"
                           class="inline-flex items-center px-4 py-2 bg-white border border-gray-300 rounded-md font-semibold text-xs text-gray-700 uppercase tracking-widest hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2">
                            {{ __('Home') }}
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>
</x-app-layout>
