{{-- Wireframe-04: Wijzig Leveranciergegevens. --}}
<x-wireframe-layout titel="Wijzig Leveranciergegevens">
    {{-- Melding na "Sla op" (scenario_01 of scenario_02); na 3 seconden
         gaat de gebruiker automatisch naar Leverancier Details. --}}
    @if (session()->has('melding'))
        <div id="melding" role="alert"
             class="mb-4 border p-3 text-sm {{ session('gelukt') ? 'border-green-400 bg-green-50 text-green-900' : 'border-red-400 bg-red-50 text-red-900' }}">
            {{ session('melding') }}
        </div>

        <script>
            setTimeout(function () {
                window.location.href = @json(route('leverancier.wijzigen.details', $leverancier->Id));
            }, 3000);
        </script>
    @endif

    @php
        $velden = [
            'Naam'              => ['label' => 'Naam',              'max' => 50],
            'ContactPersoon'    => ['label' => 'Contactpersoon',    'max' => 50],
            'LeverancierNummer' => ['label' => 'Leveranciernummer', 'max' => 15],
            'Mobiel'            => ['label' => 'Mobiel',            'max' => 12],
            'Straat'            => ['label' => 'Straatnaam',        'max' => 50],
            'Huisnummer'        => ['label' => 'Huisnummer',        'max' => 6],
            'Postcode'          => ['label' => 'Postcode',          'max' => 6],
            'Stad'              => ['label' => 'Stad',              'max' => 50],
        ];
    @endphp

    <form method="POST" action="{{ route('leverancier.wijzigen.opslaan', $leverancier->Id) }}">
        @csrf
        @method('PUT')

        <div class="space-y-3">
            @foreach ($velden as $veld => $instelling)
                <div class="grid grid-cols-2 items-center gap-4">
                    <label for="{{ $veld }}" class="text-gray-900">{{ $instelling['label'] }}:</label>
                    <div>
                        <input id="{{ $veld }}" name="{{ $veld }}" type="text"
                               value="{{ old($veld, $leverancier->{$veld}) }}"
                               maxlength="{{ $instelling['max'] }}" required
                               class="block w-full border-gray-400 text-sm focus:border-gray-800 focus:ring-gray-800">
                        @error($veld)
                            <p class="mt-1 text-sm text-red-700">{{ $message }}</p>
                        @enderror
                    </div>
                </div>
            @endforeach
        </div>

        <div class="mt-6 flex items-center justify-between">
            <button type="submit" class="border border-gray-800 px-6 py-2 text-gray-900 hover:bg-gray-100">Sla Op</button>

            <div class="flex gap-2">
                <a href="{{ route('leverancier.wijzigen.details', $leverancier->Id) }}" class="border border-gray-800 px-6 py-2 text-gray-900 hover:bg-gray-100">terug</a>
                <a href="{{ route('dashboard') }}" class="border border-gray-800 px-6 py-2 text-gray-900 hover:bg-gray-100">home</a>
            </div>
        </div>
    </form>
</x-wireframe-layout>
