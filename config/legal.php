<?php

/*
|--------------------------------------------------------------------------
| Public legal pages (Privacy Policy, Terms, Support, Account Deletion)
|--------------------------------------------------------------------------
|
| Values shown on the public pages linked from the app stores and the app.
| Override per server in .env without touching the code.
|
*/

return [
    'app_name' => env('LEGAL_APP_NAME', 'Healthapp'),
    'org_name' => env('LEGAL_ORG_NAME', 'CharityTools'),
    'org_address' => env('LEGAL_ORG_ADDRESS', 'I Q Centre Ltd, Unit 18 Klaxon Tyseley Industrial Estate, 751 Warwick Road, Tyseley, Birmingham B11 2HA, United Kingdom'),
    'support_email' => env('LEGAL_SUPPORT_EMAIL', 'apps@charitytools.org'),
    'support_phone' => env('LEGAL_SUPPORT_PHONE', '+91 9594887000'),
    'last_updated' => env('LEGAL_LAST_UPDATED', '3 December 2026'),
    // How long patient records are kept after the last visit, e.g. "8 years".
    // Leave empty until decided: the pages then use general wording instead of a fixed period.
    'retention' => env('LEGAL_RETENTION'),
    // Working days to answer support / deletion requests
    'response_days' => env('LEGAL_RESPONSE_DAYS', 30),
];
