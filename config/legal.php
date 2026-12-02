<?php

/*
|--------------------------------------------------------------------------
| Public legal pages (Privacy Policy, Terms, Support, Account Deletion)
|--------------------------------------------------------------------------
|
| Values shown on the public pages linked from the app stores and the app.
| Values in [brackets] are placeholders until the organization confirms them.
| Override per server in .env without touching the code.
|
*/

return [
    'app_name' => env('LEGAL_APP_NAME', 'Healthapp'),
    'org_name' => env('LEGAL_ORG_NAME', '[Organization name]'),
    'org_address' => env('LEGAL_ORG_ADDRESS', '[Organization address]'),
    'support_email' => env('LEGAL_SUPPORT_EMAIL', '[support@example.org]'),
    'support_phone' => env('LEGAL_SUPPORT_PHONE'),
    'last_updated' => env('LEGAL_LAST_UPDATED', '2 December 2026'),
    // How long records are kept after the last activity (shown in policy text)
    'retention' => env('LEGAL_RETENTION', '[retention period, e.g. 7 years]'),
    // Working days to answer support / deletion requests
    'response_days' => env('LEGAL_RESPONSE_DAYS', 30),
];
