<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="index, follow">
    <title>@yield('title') · {{ config('legal.app_name') }}</title>
    <style>
        :root {
            --bg: #f6f7f9; --card: #ffffff; --text: #1f2933; --muted: #5f6b7a;
            --border: #e3e7ed; --accent: #0f766e;
        }
        @media (prefers-color-scheme: dark) {
            :root {
                --bg: #0f1720; --card: #16212d; --text: #e6ebf0; --muted: #9aa8b6;
                --border: #26333f; --accent: #2dd4bf;
            }
        }
        * { box-sizing: border-box; }
        body {
            margin: 0; background: var(--bg); color: var(--text);
            font: 16px/1.65 -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif;
            -webkit-text-size-adjust: 100%;
        }
        header { border-bottom: 1px solid var(--border); background: var(--card); }
        .wrap { max-width: 760px; margin: 0 auto; padding: 0 20px; }
        header .wrap { display: flex; align-items: center; gap: 10px; padding-top: 14px; padding-bottom: 14px; }
        .brand { font-weight: 700; font-size: 18px; color: var(--text); text-decoration: none; }
        main { padding: 28px 0 40px; }
        article { background: var(--card); border: 1px solid var(--border); border-radius: 12px; padding: 24px 22px; }
        h1 { font-size: 26px; line-height: 1.25; margin: 0 0 4px; }
        h2 { font-size: 19px; margin: 28px 0 8px; }
        p, li { overflow-wrap: anywhere; }
        ul { padding-left: 22px; }
        .updated { color: var(--muted); font-size: 14px; margin: 0 0 20px; }
        a { color: var(--accent); }
        .note { border-left: 3px solid var(--accent); padding: 8px 14px; background: var(--bg); border-radius: 6px; }
        footer { color: var(--muted); font-size: 14px; padding-bottom: 32px; }
        footer nav { display: flex; flex-wrap: wrap; gap: 8px 18px; margin-bottom: 8px; }
        footer a { text-decoration: none; }
        footer a[aria-current="page"] { font-weight: 700; text-decoration: underline; }
    </style>
</head>
<body>
<header>
    <div class="wrap">
        <a class="brand" href="{{ route('legal.privacy') }}">{{ config('legal.app_name') }}</a>
    </div>
</header>
<main>
    <div class="wrap">
        <article>
            <h1>@yield('title')</h1>
            <p class="updated">Last updated: {{ config('legal.last_updated') }}</p>
            @yield('content')
        </article>
    </div>
</main>
<footer>
    <div class="wrap">
        <nav aria-label="Legal pages">
            @foreach ([
                'legal.privacy' => 'Privacy Policy',
                'legal.terms' => 'Terms of Use',
                'legal.support' => 'Support',
                'legal.deletion' => 'Account & Data Deletion',
            ] as $routeName => $label)
                <a href="{{ route($routeName) }}" @if (request()->routeIs($routeName)) aria-current="page" @endif>{{ $label }}</a>
            @endforeach
        </nav>
        &copy; {{ date('Y') }} {{ config('legal.org_name') }}
    </div>
</footer>
</body>
</html>
