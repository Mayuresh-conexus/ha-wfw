@extends('legal.layout')

@section('title', 'Privacy Policy')

@section('content')
    <p>
        This Privacy Policy explains how {{ config('legal.org_name') }} ("we", "us") collects, uses and protects
        information in the {{ config('legal.app_name') }} mobile app and its admin system (together, the "Service").
    </p>

    <div class="note">
        <p>
            {{ config('legal.app_name') }} is used only by authorized volunteers at our healthcare camps and programs.
            Accounts are created by our administrators. There is no public sign-up.
        </p>
    </div>

    <h2>1. Who is responsible for your data</h2>
    <p>
        {{ config('legal.org_name') }}, {{ config('legal.org_address') }}, is responsible for the personal data
        processed through the Service. Contact: <a href="mailto:{{ config('legal.support_email') }}">{{ config('legal.support_email') }}</a>.
    </p>

    <h2>2. Information we collect</h2>
    <p><strong>About volunteers (app users):</strong></p>
    <ul>
        <li>Name, email address, gender and role.</li>
        <li>The programs and projects you are assigned to.</li>
        <li>Login session tokens, used to keep you signed in.</li>
        <li>Which records you created and when.</li>
    </ul>

    <p><strong>About patients (entered by volunteers with the patient's consent):</strong></p>
    <ul>
        <li>Identity and contact details: name, date of birth, gender, mobile number, email, occupation, profile photo.</li>
        <li>Health information: height, weight, blood pressure, heart rate, temperature, oxygen saturation, smoking
            and alcohol habits, general and family health, reason for visit, current medication, malaria and HIV test
            results, symptoms and answers to health questions, prescribed medicines and notes.</li>
        <li>Photos and documents attached to the patient or record (for example test reports), and a signature.</li>
        <li>The program, project, doctors and general practitioners (GPs) linked to the patient's records.</li>
    </ul>

    <p><strong>Device permissions:</strong> the app asks for the camera and photos/files only when you choose to take or
        attach a photo or document. We do not collect your location, contacts or other device data.</p>

    <h2>3. How we use information</h2>
    <ul>
        <li>To register patients and record their health assessments at our camps and programs.</li>
        <li>To let assigned doctors and GPs review records, follow up and schedule calls with patients.</li>
        <li>To manage volunteer accounts, programs and projects.</li>
        <li>To keep the Service secure, fix problems and prepare anonymous statistics (for example patient counts per project).</li>
    </ul>
    <p>We do not use the data for advertising, and we do not sell personal data.</p>

    <h2>4. Who can see the information</h2>
    <ul>
        <li>The volunteer who entered it, and volunteers assigned to the same project.</li>
        <li>Doctors and GPs assigned to the patient's record.</li>
        <li>Our authorized administrators.</li>
        <li>Our hosting provider, which stores the data on our behalf under a confidentiality agreement.</li>
        <li>Authorities, if the law requires us to share it.</li>
    </ul>
    <p>The app contains no advertising, analytics or third-party tracking tools.</p>

    <h2>5. Storage and security</h2>
    <ul>
        <li>All data sent between the app and our server is encrypted (HTTPS).</li>
        <li>Data is stored on our secured server. Access is limited by user roles and login.</li>
        <li>So it works without internet, the app stores patients and records on the device until they are synced, plus a
            copy of reference lists (symptoms, questions, medicines). Synced items stay on the device so the volunteer
            can see completed work. They are deleted when the app is uninstalled.</li>
        <li>Volunteers must keep their login details private and use a phone protected by a screen lock.</li>
    </ul>

    <h2>6. How long we keep data</h2>
    <p>
        @if (config('legal.retention'))
            We keep patient records for {{ config('legal.retention') }} after the last visit, or longer if the law requires it,
            so doctors can follow up.
        @else
            We keep patient records only as long as needed so doctors can follow up, and as long as the law requires.
        @endif Volunteer accounts are kept while the volunteer is active and deleted on request,
        as explained on the <a href="{{ route('legal.deletion') }}">Account &amp; Data Deletion</a> page.
    </p>

    <h2>7. Your rights</h2>
    <p>
        Patients and volunteers can ask to see, correct or delete their personal data, or to object to its use.
        Email <a href="mailto:{{ config('legal.support_email') }}">{{ config('legal.support_email') }}</a>. We answer within
        {{ config('legal.response_days') }} days. We may need to confirm your identity first.
    </p>
    <p>
        If you are unhappy with how we handle your data, you can complain to the data protection authority in your
        country. In the UK this is the Information Commissioner's Office (<a href="https://ico.org.uk">ico.org.uk</a>).
    </p>

    <h2>8. Children</h2>
    <p>
        The app is used only by adult volunteers. Health data about children may be entered when a parent or guardian
        brings the child to a camp and gives consent. It is protected the same way as adult data.
    </p>

    <h2>9. Changes to this policy</h2>
    <p>
        We may update this policy. The "Last updated" date at the top shows the latest version. Important changes will be
        announced to volunteers.
    </p>

    <h2>10. Contact</h2>
    <p>
        {{ config('legal.org_name') }}<br>
        {{ config('legal.org_address') }}<br>
        <a href="mailto:{{ config('legal.support_email') }}">{{ config('legal.support_email') }}</a>
    </p>
@endsection
