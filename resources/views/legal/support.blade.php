@extends('legal.layout')

@section('title', 'Support')

@section('content')
    <p>Need help with {{ config('legal.app_name') }}? Contact us:</p>
    <ul>
        <li>Email: <a href="mailto:{{ config('legal.support_email') }}">{{ config('legal.support_email') }}</a></li>
        @if (config('legal.support_phone'))
            <li>Phone: <a href="tel:{{ preg_replace('/[^\d+]/', '', config('legal.support_phone')) }}">{{ config('legal.support_phone') }}</a></li>
        @endif
    </ul>
    <p>We usually reply within 2 working days. Include your email, phone model and app version (Profile screen).</p>

    <h2>Can't sign in</h2>
    <ul>
        <li>Check your email and password. Passwords are case-sensitive.</li>
        <li>Only volunteer accounts can sign in to the app. Accounts and password resets are handled by your program
            administrator. Ask them, or email us.</li>
    </ul>

    <h2>Records not syncing</h2>
    <ul>
        <li>Make sure you have internet, then open the Sync screen and try again.</li>
        <li>Do not uninstall the app or clear its data while records are waiting to sync. They would be lost.</li>
        <li>If a record keeps failing, email us the error message shown on the Sync screen.</li>
    </ul>

    <h2>Programs, symptoms or medicines missing</h2>
    <p>
        With internet on, tap <strong>Download Offline Data</strong> (cloud icon on Home, or in Profile). If a program or
        project is still missing, ask your administrator to assign it to you.
    </p>

    <h2>Privacy and deletion</h2>
    <p>
        See our <a href="{{ route('legal.privacy') }}">Privacy Policy</a> and
        <a href="{{ route('legal.deletion') }}">Account &amp; Data Deletion</a> page.
    </p>
@endsection
