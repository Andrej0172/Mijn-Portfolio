{{-- Wireframe-03: Leverancier Details. --}}
<x-wireframe-layout titel="Leverancier Details">
    @php
        $velden = [
            'Naam'              => $leverancier->Naam,
            'Contactpersoon'    => $leverancier->ContactPersoon,
            'Leveranciernummer' => $leverancier->LeverancierNummer,
            'Mobiel'            => $leverancier->Mobiel,
            'Straatnaam'        => $leverancier->Straat,
            'Huisnummer'        => $leverancier->Huisnummer,
            'Postcode'          => $leverancier->Postcode,
            'Stad'              => $leverancier->Stad,
        ];
    @endphp

    <table class="w-full border-collapse border border-gray-400 text-sm">
        <tbody>
            @foreach ($velden as $label => $waarde)
                <tr>
                    <th scope="row" class="w-1/2 border border-gray-400 px-3 py-2 text-left font-normal">{{ $label }}</th>
                    <td class="border border-gray-400 px-3 py-2 text-center">{{ $waarde }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>

    <div class="mt-6 flex items-center justify-between">
        <a href="{{ route('leverancier.wijzigen.bewerken', $leverancier->Id) }}" class="border border-gray-800 px-6 py-2 text-gray-900 hover:bg-gray-100">Wijzig</a>

        <div class="flex gap-2">
            <a href="{{ route('leverancier.wijzigen.overzicht', ['pagina' => request()->integer('pagina', 1)]) }}" class="border border-gray-800 px-6 py-2 text-gray-900 hover:bg-gray-100">terug</a>
            <a href="{{ route('dashboard') }}" class="border border-gray-800 px-6 py-2 text-gray-900 hover:bg-gray-100">home</a>
        </div>
    </div>
</x-wireframe-layout>
