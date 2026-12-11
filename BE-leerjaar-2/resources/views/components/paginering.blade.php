@props(['paginering', 'route'])

{{-- Server-side paginering: elke link vraagt een nieuwe pagina op bij de
     server (?pagina=n). De database levert alleen de rijen van die pagina. --}}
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
                <a href="{{ route($route, ['pagina' => $paginering->huidigePagina() - 1]) }}"
                   class="rounded-md border border-gray-300 px-3 py-1 text-gray-700 hover:bg-gray-100">
                    &laquo; {{ __('Vorige') }}
                </a>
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
                    <a href="{{ route($route, ['pagina' => $pagina]) }}"
                       class="rounded-md border border-gray-300 px-3 py-1 text-gray-700 hover:bg-gray-100">{{ $pagina }}</a>
                @endif
            </li>
        @endforeach

        <li>
            @if ($paginering->heeftVolgende())
                <a href="{{ route($route, ['pagina' => $paginering->huidigePagina() + 1]) }}"
                   class="rounded-md border border-gray-300 px-3 py-1 text-gray-700 hover:bg-gray-100">
                    {{ __('Volgende') }} &raquo;
                </a>
            @else
                <span class="rounded-md border border-gray-200 px-3 py-1 text-gray-400">{{ __('Volgende') }} &raquo;</span>
            @endif
        </li>
    </ul>
</nav>
