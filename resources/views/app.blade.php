<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Antares Resources SAC - Ingenieros Consultores especializados en servicios de ingeniería, HSE y gestión social para proyectos mineros y energéticos.">
    <meta name="keywords" content="ingeniería, consultoría, HSE, gestión social, minería, energía">
    <title>ANTARES RESOURCES - Ingenieros Consultores</title>

    @if (app()->isProduction())
        @foreach (glob(public_path('build/manifest.json')) as $manifest)
            @php
                $assets = json_decode(file_get_contents($manifest), true);
                $entry = $assets['resources/js/app.js'] ?? null;
            @endphp
            @if ($entry)
                <link rel="stylesheet" href="{{ asset('build/' . $entry['css'][0]) }}">
            @endif
        @endforeach
    @else
        <script type="module">
            import RefreshRuntime from 'http://localhost:5173/@react-refresh'
            RefreshRuntime.inlineSourceMap = false
        </script>
    @endif

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #f9f9f9;
        }

        #app {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
    </style>
</head>
<body>
    <div id="app"></div>

    @if (app()->isProduction())
        @php
            $assets = json_decode(file_get_contents(public_path('build/manifest.json')), true);
            $entry = $assets['resources/js/app.js'] ?? null;
        @endphp
        @if ($entry)
            <script type="module" src="{{ asset('build/' . $entry['file']) }}"></script>
        @endif
    @else
        <script type="module" src="http://localhost:5173/resources/js/app.js"></script>
    @endif
</body>
</html>
