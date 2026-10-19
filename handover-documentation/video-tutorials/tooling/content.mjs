// Written documentation shown beside each video on the tutorials page.
// chapters: [sceneIndex, title] — the time is taken from the recorded videos/<slug>.json.
export const MODULES = {
  1: {
    summary: 'Sign in, find your way around, and learn the list screen that every area shares.',
    chapters: [[1, 'Signing in'], [3, 'Operations Console'], [6, 'The sidebar'], [7, 'List screens'], [9, 'Searching'], [10, 'Editing'], [11, 'Inactive vs delete'], [12, 'User menu']],
    steps: [
      'Open your site address followed by <code>/admin</code> and sign in with the email and password from your administrator.',
      'The <b>Console</b> is your home screen: live overview cards, 12-month trends, then recent records and upcoming calls. It refreshes on its own.',
      'The <b>sidebar</b> lists every area your role can access; the number beside each item is how many entries it holds.',
      'On any list: <b>New</b> creates, the search box filters as you type, the funnel opens filters, the columns button shows or hides columns. Click a column heading to sort.',
      'Simple areas (Specialities, Programs, Projects, Symptoms, Medicines) edit in a pop-up; larger ones (Patients, Records, Questions, Users) open a full page.',
      'Your avatar (top right) opens <b>Profile</b> and <b>Sign out</b>.',
    ],
    tips: [
      ['Sign-in limit', 'Five attempts every ten minutes. If locked out, wait ten minutes or use <i>Forgot password?</i>'],
      ['Prefer Inactive', 'Setting an item to Inactive hides it from selection lists but keeps existing records working. Deletion cannot be undone from the panel.'],
    ],
  },
  2: {
    summary: 'Create accounts for clinicians and volunteers, understand roles, and keep your own account secure.',
    links: [[3, 'Volunteers and GPs are assigned to projects'], [7, 'Roles decide who appears in a record’s care-team lists']],
    chapters: [[1, 'Users list'], [2, 'The five roles'], [3, 'Creating a GP'], [7, 'Creating a volunteer'], [11, 'Deactivating an account'], [12, 'Roles & permissions'], [15, 'Your profile']],
    steps: [
      'Go to <b>Users</b> (under Filament Shield) and click <b>New user</b>.',
      'Enter <b>Name</b>, <b>Email</b> and optionally <b>Mobile</b>.',
      'Set an initial <b>Password</b>: at least 12 characters with upper and lower case letters, a number and a symbol. Passwords found in public breaches are rejected.',
      'Choose one or more <b>Roles</b>. This decides everything the person can see and do.',
      'For a volunteer, use <b>Doctors / GP</b> to link the clinicians who review their patients.',
      'Leave <b>Active Status</b> on and click <b>Create</b>.',
    ],
    table: {
      head: ['Role', 'What they do'],
      rows: [
        ['Super admin', 'Full access to everything, including roles and permissions.'],
        ['Admin', 'Day-to-day administration: programmes, projects, patients, records, users.'],
        ['Doctor', 'Reviews clinical records, sets patient status, prescribes, joins video calls.'],
        ['GP', 'General practitioner attached to projects; reviews records and takes calls.'],
        ['Volunteer', 'Works in the field on the mobile app; does not use this panel.'],
      ],
    },
    tips: [
      ['Deactivate, don’t delete', 'When someone leaves, switch Active Status off. Access stops immediately and their name stays on the records and comments they created.'],
      ['Changing a role', 'Permission changes apply instantly to everyone with that role. Create a new role and move one person across to test first.'],
    ],
  },
  3: {
    summary: 'A programme is the initiative; a project is that programme running in one place, for a set period, with a named team.',
    links: [[2, 'The care team must already have user accounts'], [7, 'Records are linked to a project and programme']],
    chapters: [[1, 'Creating a programme'], [4, 'Creating a project'], [5, 'Doctors / GP'], [6, 'Volunteer'], [7, 'Dates, budget, programme'], [8, 'Location'], [10, 'Missing project checklist']],
    steps: [
      '<b>Programs → New Program</b>: enter the name, set Status to <b>Active</b>, add a description, click <b>Create</b>.',
      '<b>Projects → New Project</b>: enter the name and set Status to Active.',
      'Add the clinicians under <b>Doctors / GP</b> (several allowed) and choose the field <b>Volunteer</b>.',
      'Set <b>Start</b> and <b>End Date</b>, an optional <b>Budget</b>, and link the <b>Program</b>.',
      'Choose <b>Country → State → City</b> (required; each list narrows the next). Use <b>Other City</b> if it isn’t listed.',
      'Click <b>Create</b>.',
    ],
    tips: [
      ['The volunteer field matters', 'The volunteer named on a project is the person whose mobile app shows that project.'],
      ['“My project is missing from the app”', 'Check: the volunteer is named on the project, the project is Active, and their user account is Active.'],
      ['Adding several', '<i>Create &amp; create another</i> saves and reopens a blank form.'],
    ],
  },
  4: {
    summary: 'The shared vocabulary the questionnaire and records rely on: specialities, body sections, symptoms and medicines.',
    links: [[5, 'Questions belong to a symptom'], [7, 'Clinicians pick medicines on a record']],
    chapters: [[1, 'Specialities'], [2, 'Body sections'], [3, 'Symptoms'], [5, 'The Critical flag'], [6, 'Medicines'], [9, 'Inactive vs delete']],
    steps: [
      '<b>Specialities → New Speciality</b>: a name and a status.',
      'Body sections group symptoms. They are not in the sidebar; open <code>/admin/body-sections</code>.',
      '<b>Symptoms → New Symptom</b>: name, <b>Body Sections</b>, optional <b>Tag</b>, Active, and <b>Critical</b> (Yes flags it for urgent clinical attention).',
      '<b>Medicines → New medicine</b>: link one or more <b>Symptoms</b>, then name, type (tablet, syrup, capsule), dosage, and <b>Is active</b>.',
    ],
    tips: [
      ['Why link medicines to symptoms?', 'It lets the system suggest relevant medicines when a clinician reviews a record for those symptoms.'],
      ['Check before adding', 'Search first: adding a symptom with an existing name creates a confusing duplicate.'],
    ],
  },
  5: {
    summary: 'Build the branching questionnaire volunteers follow on the mobile app: each answer leads to another question or ends the flow.',
    links: [[4, 'Each question belongs to a symptom']],
    chapters: [[1, 'Questions list'], [2, 'Plan the flow'], [3, 'Build backwards'], [4, 'Category, symptom, index'], [6, 'Answers & next question'], [8, 'The opening question'], [10, 'Linking a branch'], [12, 'Tips for big flows']],
    steps: [
      'Sketch the flow first. You can only link to a question that already exists, so create the <b>last</b> questions first.',
      '<b>Questions → New question</b>: choose <b>Gender / Category</b> (Male, Female or Child), the <b>Symptom</b>, and the <b>Question Index</b> (its order).',
      'Write the <b>Question</b> in the editor.',
      'Under <b>Answers</b>, enter each <b>Answer Option</b>; click <b>Add to answers</b> for more.',
      'For each answer, set <b>Next Question</b>, or leave <i>None (End Flow)</i>. The list only offers questions for the same symptom.',
      'Keep Status Active and click <b>Create</b>.',
    ],
    tips: [
      ['Avoid loops and dead ends', 'Create all questions first, then go back and set the Next Question links.'],
    ],
  },
  6: {
    summary: 'Register and maintain patients: required details, vital signs, test results and documents.',
    links: [[7, 'A record starts by choosing the patient']],
    chapters: [[1, 'List, search & export'], [2, 'Required fields'], [4, 'Clinical context'], [6, 'Tests & uploads'], [7, 'Vital signs'], [8, 'Saving'], [9, 'Finding a patient']],
    steps: [
      '<b>Patients → New patient</b>. Required: <b>Name</b>, <b>Filenumber</b> (unique), <b>Gender</b>, <b>Preferred Physician</b>.',
      'Add contact details, date of birth, <b>Reason To Visit</b> and <b>Family Health Reason</b>.',
      'Record test results as text and attach the documents: drag a file onto a box or click <b>Browse</b> (images or PDF, up to 5 MB).',
      'Enter vital signs: blood pressure, heart rate, temperature, oxygen saturation, height and weight (with units).',
      'Set lifestyle answers, keep Status Active, click <b>Create</b>.',
      'Use <b>Export patients</b> on the list for a CSV you can open in Excel.',
    ],
    tips: [
      ['File numbers', 'Must be unique. Agree a numbering convention before you start.'],
      ['Preferred Physician', 'Records whether the patient prefers a male or a female clinician.'],
    ],
  },
  7: {
    summary: 'A record is one clinical encounter. Everything from the earlier modules comes together here.',
    links: [[6, 'The patient'], [3, 'The project and programme'], [2, 'The care team'], [4, 'The medicine catalogue'], [8, 'Calls are booked from the record']],
    chapters: [[1, 'Records list'], [2, 'Choosing the patient'], [3, 'Patient Summary'], [4, 'Care team'], [5, 'Project & programme'], [6, 'Medicines'], [7, 'Status'], [8, 'Notes & saving'], [9, 'Record panels'], [10, 'Prescriptions'], [12, 'Comments'], [13, 'Treatment complete']],
    steps: [
      '<b>Records → New record</b>. Choose the <b>Patient</b> (the only required field); open <b>Patient Summary</b> to see their details and documents.',
      'Assign <b>Doctors</b>, <b>GP</b> and <b>Volunteer</b>. Each list only offers people with that role.',
      'Link the <b>Project</b> and <b>Program</b>, select <b>Medicines</b>, and set the <b>Status</b>.',
      'Add <b>Record Type</b>, <b>Notes</b> and any <b>Attachments</b>, then click <b>Create</b>.',
      'On the saved record, use the panels below the form: <b>Prescriptions → New record prescription</b> and <b>Comment → Add Comment</b>.',
      'When care is finished, use <b>Mark Treatment Complete</b> at the top of the page.',
    ],
    table: {
      head: ['Status', 'Use it when'],
      rows: [
        ['Normal', 'Nothing of concern found.'],
        ['Critical', 'Urgent clinical attention is needed.'],
        ['Medicine Prescribed', 'Medication has been prescribed.'],
        ['Required Specialist Doctor', 'The case needs referral to a specialist.'],
        ['No Treatment Required', 'Reviewed; no treatment necessary.'],
        ['Required Additional Reports', 'Waiting on further tests or documents.'],
        ['Video call Scheduled', 'A consultation has been arranged (set automatically when a call is booked).'],
        ['Treatment Complete', 'The episode of care is finished.'],
      ],
    },
    tips: [
      ['Use comments, not email', 'Comments keep the hand-over conversation attached to the record.'],
      ['Panels load as you scroll', 'Calls, Prescriptions and Comment appear below the form once you scroll down.'],
    ],
  },
  8: {
    summary: 'Book a Zoom consultation from a record; the system creates the meeting and notifies everyone.',
    links: [[7, 'Calls are booked from a record'], [1, 'Upcoming calls appear on the Console']],
    chapters: [[1, 'Open the record'], [2, 'Schedule Call'], [3, 'Participants'], [4, 'Date, time, room'], [5, 'What happens next'], [6, 'If Zoom is unavailable'], [7, 'All scheduled calls'], [8, 'Console'], [9, 'Series wrap-up']],
    steps: [
      'Open the patient’s record and click <b>Schedule Call</b> (top right).',
      'Patient and volunteer are filled in from the record. Choose the <b>GP / Doctor</b>.',
      'Set <b>Schedule Date</b>, <b>Start Time</b>, <b>End Time</b> and a <b>Room Name</b>, then <b>Submit</b>.',
      'Automatically: a Zoom meeting is created and stored on the call, an email goes to patient, volunteer and clinician, and the record status becomes <i>Video call Scheduled</i> unless a more specific status is already set.',
      'See every call at <code>/admin/scheduled-calls</code> (not in the sidebar) and upcoming ones on the Console.',
    ],
    tips: [
      ['No link or email?', 'The booking is always saved. A missing link or email usually means a Zoom or mail setting needs attention; report it to technical support.'],
    ],
  },
};
