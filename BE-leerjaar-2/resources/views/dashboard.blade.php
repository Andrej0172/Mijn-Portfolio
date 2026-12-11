{{-- Wireframe-01: Homepagina met de links Overzicht Allergenen (opdracht 4) en Wijzigen Leveranciers. --}}
<x-wireframe-layout titel="Homepagina">
    <ul class="space-y-3 text-lg">
        @can('allergenen.bekijken')
            <li>
                <a href="{{ route('allergenen.overzicht') }}" class="text-gray-900 underline underline-offset-4 hover:text-blue-700">Overzicht Allergenen</a>
            </li>
        @endcan

        @can('leverancier.wijzigen')
            <li>
                <a href="{{ route('leverancier.wijzigen.overzicht') }}" class="text-gray-900 underline underline-offset-4 hover:text-blue-700">Wijzigen Leveranciers</a>
            </li>
        @endcan

        {{-- Links voor de andere rollen (schermen uit opdracht 1 en 2). --}}
        @cannot('leverancier.wijzigen')
            @can('magazijn.bekijken')
                <li><a href="{{ route('leverancier.overzicht') }}" class="text-gray-900 underline underline-offset-4 hover:text-blue-700">Overzicht Leveranciers</a></li>
                <li><a href="{{ route('magazijn.index') }}" class="text-gray-900 underline underline-offset-4 hover:text-blue-700">Overzicht Magazijn</a></li>
            @endcan
        @endcannot
    </ul>
</x-wireframe-layout>
