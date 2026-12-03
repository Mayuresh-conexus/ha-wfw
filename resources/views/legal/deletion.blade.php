@extends('legal.layout')

@section('title', 'Account & Data Deletion')

@section('content')
    <p>
        This page explains how to delete a {{ config('legal.app_name') }} account and the data linked to it.
        {{ config('legal.app_name') }} is provided by {{ config('legal.org_name') }}.
    </p>

    <h2>Delete a volunteer account</h2>
    <ol>
        <li>Email <a href="mailto:{{ config('legal.support_email') }}?subject=Account%20deletion%20request">{{ config('legal.support_email') }}</a>
            from the email address of your account, with the subject "Account deletion request".</li>
        <li>Before you send it, sync any records still waiting on your phone.</li>
        <li>We confirm your identity and delete the account within {{ config('legal.response_days') }} days, then email
            you when it's done.</li>
    </ol>

    <h3>What is deleted</h3>
    <ul>
        <li>Your account: name, email, gender, password and login sessions.</li>
        <li>Your assignments to programs and projects.</li>
    </ul>

    <h3>What is kept</h3>
    <ul>
        <li>Patient records you created are part of the patients' medical history. They are kept
            @if (config('legal.retention')) for {{ config('legal.retention') }} @else only as long as needed @endif
            so doctors can continue care, and are no longer linked to your account for
            any other use.</li>
        <li>Information we must keep by law.</li>
    </ul>
    <p>Data stored on your phone is deleted when you uninstall the app.</p>

    <h2>Delete patient data</h2>
    <p>
        A patient (or their parent or guardian) can ask us to see, correct or delete their data. Email
        <a href="mailto:{{ config('legal.support_email') }}?subject=Patient%20data%20request">{{ config('legal.support_email') }}</a>
        with the patient's name, date of birth and the camp or program they attended. We answer within
        {{ config('legal.response_days') }} days. If the law requires us to keep part of a medical record, we will explain which part and why.
    </p>
@endsection
