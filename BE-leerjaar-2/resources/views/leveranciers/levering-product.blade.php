<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Levering product') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">

                    {{-- Product- en leveranciersgegevens (Wireframe-04). --}}
                    <div class="mb-4 flex flex-wrap items-baseline gap-x-6 gap-y-1">
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Product') }}:</span>
                            <span class="font-medium text-gray-900">{{ $gegevens->ProductNaam }}</span>
                        </div>
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Leverancier') }}:</span>
                            <span class="font-medium text-gray-900">{{ $gegevens->LeverancierNaam }}</span>
                        </div>
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Contactpersoon') }}:</span>
                            <span class="font-medium text-gray-900">{{ $gegevens->ContactPersoon }}</span>
                        </div>
                        <div>
                            <span class="text-sm text-gray-500">{{ __('Mobiel') }}:</span>
                            <span class="font-medium text-gray-900">{{ $gegevens->Mobiel }}</span>
                        </div>
                    </div>

                    {{-- Melding uit de stored procedure: het product wordt niet meer
                         geproduceerd. Er is niets opgeslagen; na 4 seconden gaat de
                         gebruiker automatisch naar Geleverde producten. --}}
                    @if ($melding)
                        <div class="mb-4 rounded-md border border-red-300 bg-red-50 p-4 text-sm text-red-900" role="alert">
                            {{ $melding }}
                        </div>

                        <script>
                            setTimeout(function () {
                                window.location.href = @json(route('leverancier.producten', $gegevens->LeverancierId));
                            }, 4000);
                        </script>
                    @endif

                    @if ($errors->any())
                        <div class="mb-4 rounded-md border border-red-300 bg-red-50 p-4 text-sm text-red-900" role="alert">
                            <ul class="list-disc ms-5">
                                @foreach ($errors->all() as $fout)
                                    <li>{{ $fout }}</li>
                                @endforeach
                            </ul>
                        </div>
                    @endif

                    <form method="POST" action="{{ route('levering.opslaan', [
                            'leverancier' => $gegevens->LeverancierId,
                            'product'     => $gegevens->ProductId,
                        ]) }}">
                        @csrf

                        <div class="grid grid-cols-1 gap-6 sm:grid-cols-2 max-w-2xl">
                            <div>
                                <label for="Aantal" class="block text-sm font-medium text-gray-700">
                                    {{ __('Aantal producteenheden') }}
                                </label>
                                <input
                                    id="Aantal"
                                    name="Aantal"
                                    type="number"
                                    min="1"
                                    step="1"
                                    required
                                    value="{{ old('Aantal') }}"
                                    class="mt-1 block w-full rounded-md border border-gray-300 bg-white px-3 py-2 text-sm shadow-sm focus:border-indigo-500 focus:outline-none focus:ring-1 focus:ring-indigo-500 @error('Aantal') border-red-400 @enderror"
                                />
                                @error('Aantal')
                                    <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                                @enderror
                            </div>

                            <div>
                                <label for="DatumEerstVolgendeLevering" class="block text-sm font-medium text-gray-700">
                                    {{ __('Datum eerstvolgende levering') }}
                                </label>
                                <input
                                    id="DatumEerstVolgendeLevering"
                                    name="DatumEerstVolgendeLevering"
                                    type="date"
                                    required
                                    value="{{ old('DatumEerstVolgendeLevering') }}"
                                    class="mt-1 block w-full rounded-md border border-gray-300 bg-white px-3 py-2 text-sm shadow-sm focus:border-indigo-500 focus:outline-none focus:ring-1 focus:ring-indigo-500 @error('DatumEerstVolgendeLevering') border-red-400 @enderror"
                                />
                                @error('DatumEerstVolgendeLevering')
                                    <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                                @enderror
                            </div>
                        </div>

                        <div class="mt-6 flex flex-wrap gap-3">
                            <button type="submit"
                                    class="inline-flex items-center px-4 py-2 bg-gray-800 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700 focus:bg-gray-700 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2 active:bg-gray-900">
                                {{ __('Sla op') }}
                            </button>

                            <a href="{{ route('leverancier.producten', $gegevens->LeverancierId) }}"
                               class="inline-flex items-center px-4 py-2 bg-white border border-gray-300 rounded-md font-semibold text-xs text-gray-700 uppercase tracking-widest hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2">
                                {{ __('Terug') }}
                            </a>

                            <a href="{{ url('/') }}"
                               class="inline-flex items-center px-4 py-2 bg-white border border-gray-300 rounded-md font-semibold text-xs text-gray-700 uppercase tracking-widest hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2">
                                {{ __('Home') }}
                            </a>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
</x-app-layout>
