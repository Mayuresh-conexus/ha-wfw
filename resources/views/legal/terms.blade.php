@extends('legal.layout')

@section('title', 'Terms of Use')

@section('content')
    <p>
        These Terms apply to the {{ config('legal.app_name') }} mobile app and admin system (the "Service") provided by
        {{ config('legal.org_name') }}. By signing in, you agree to these Terms and to our
        <a href="{{ route('legal.privacy') }}">Privacy Policy</a>.
    </p>

    <h2>1. Who may use the Service</h2>
    <p>
        The Service is only for volunteers, doctors, GPs and staff authorized by {{ config('legal.org_name') }}.
        Accounts are created by our administrators. You must be 18 or older.
    </p>

    <h2>2. Your account</h2>
    <ul>
        <li>Keep your email and password private and do not share your account.</li>
        <li>Use a phone protected by a screen lock, and log out on shared devices.</li>
        <li>Tell us right away if you think someone else has used your account.</li>
    </ul>

    <h2>3. Patient information</h2>
    <ul>
        <li>Only register patients who have agreed to it, and only collect what is needed for their care.</li>
        <li>Enter information accurately and sync records as soon as you have internet.</li>
        <li>Keep patient information confidential. Do not copy, screenshot or share it outside the Service.</li>
    </ul>

    <h2>4. Medical disclaimer</h2>
    <p>
        The app helps record information. It does not diagnose or give medical advice. Decisions about diagnosis and
        treatment are made by qualified doctors.
    </p>

    <h2>5. Acceptable use</h2>
    <p>
        Do not misuse the Service, try to access data you are not assigned to, or interfere with its security or operation.
        We may suspend or remove access if these Terms are broken or when your role ends.
    </p>

    <h2>6. Availability</h2>
    <p>
        We work to keep the Service available but cannot guarantee it is always error-free or online. Offline data is
        kept on your device until it syncs, so sync regularly.
    </p>

    <h2>7. Limitation of liability</h2>
    <p>
        As far as the law allows, {{ config('legal.org_name') }} is not liable for indirect losses resulting from use of,
        or inability to use, the Service.
    </p>

    <h2>8. Changes</h2>
    <p>
        We may update these Terms. The "Last updated" date shows the current version. If you keep using the Service after
        a change, you accept the new Terms.
    </p>

    <h2>9. Contact</h2>
    <p>
        Questions: <a href="mailto:{{ config('legal.support_email') }}">{{ config('legal.support_email') }}</a>
    </p>
@endsection
