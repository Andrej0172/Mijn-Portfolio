{{-- Wireframe-02: Overzicht Leveranciers (server-side paginering, max. 4). --}}
<x-wireframe-layout titel="Overzicht Leveranciers">
    <table class="w-full border-collapse border border-gray-400 text-sm">
        <thead>
            <tr>
                <th class="border border-gray-400 px-3 py-2 text-left font-semibold">Naam</th>
                <th class="border border-gray-400 px-3 py-2 text-left font-semibold">Contactpersoon</th>
                <th class="border border-gray-400 px-3 py-2 text-left font-semibold">Leveranciernummer</th>
                <th class="border border-gray-400 px-3 py-2 text-left font-semibold">Mobiel</th>
                <th class="border border-gray-400 px-3 py-2 text-left font-semibold">Leverancier Details</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($leveranciers as $leverancier)
                <tr>
                    <td class="border border-gray-400 px-3 py-2">{{ $leverancier->Naam }}</td>
                    <td class="border border-gray-400 px-3 py-2">{{ $leverancier->ContactPersoon }}</td>
                    <td class="border border-gray-400 px-3 py-2">{{ $leverancier->LeverancierNummer }}</td>
                    <td class="border border-gray-400 px-3 py-2">{{ $leverancier->Mobiel }}</td>
                    <td class="border border-gray-400 px-3 py-2 text-center">
                        <a href="{{ route('leverancier.wijzigen.details', ['leverancier' => $leverancier->Id, 'pagina' => $paginering->huidigePagina()]) }}"
                           title="Details van {{ $leverancier->Naam }}"
                           aria-label="Details van {{ $leverancier->Naam }}"
                           class="inline-flex text-gray-800 hover:text-blue-700">
                            {{-- Pen-icoon --}}
                            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="h-6 w-6" aria-hidden="true">
                                <path stroke-linecap="round" stroke-linejoin="round" d="m16.862 4.487 1.687-1.688a1.875 1.875 0 1 1 2.652 2.652L6.832 19.82a4.5 4.5 0 0 1-1.897 1.13l-2.685.8.8-2.685a4.5 4.5 0 0 1 1.13-1.897L16.863 4.487Zm0 0L19.5 7.125" />
                            </svg>
                        </a>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>

    {{-- Paginering (eis uit de opdracht, max. 4 records per pagina). --}}
    @if ($paginering->aantalPaginas() > 1)
        <nav class="mt-3 flex gap-1 text-sm" aria-label="Paginering">
            @foreach ($paginering->paginas() as $pagina)
                @if ($pagina === $paginering->huidigePagina())
                    <span aria-current="page" class="border border-gray-800 bg-gray-800 px-3 py-1 text-white">{{ $pagina }}</span>
                @else
                    <a href="{{ route('leverancier.wijzigen.overzicht', ['pagina' => $pagina]) }}" class="border border-gray-400 px-3 py-1 hover:bg-gray-100">{{ $pagina }}</a>
                @endif
            @endforeach
        </nav>
    @endif

    <div class="mt-6 flex justify-end">
        <a href="{{ route('dashboard') }}" class="border border-gray-800 px-6 py-2 text-gray-900 hover:bg-gray-100">home</a>
    </div>
</x-wireframe-layout>
