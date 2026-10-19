// Series catalogue: order, titles and how the modules depend on each other.
export const SERIES = [
  { n: 1, slug: '01-welcome-and-tour', title: 'Welcome & tour of the panel', short: 'Welcome & tour' },
  { n: 2, slug: '02-users-roles-account', title: 'Users, roles & your account', short: 'Users & roles' },
  { n: 3, slug: '03-programmes-projects', title: 'Programmes & projects', short: 'Programmes & projects' },
  { n: 4, slug: '04-clinical-reference-data', title: 'Clinical reference data', short: 'Reference data' },
  { n: 5, slug: '05-triage-questionnaire', title: 'Building the triage questionnaire', short: 'Questionnaire' },
  { n: 6, slug: '06-patients', title: 'Managing patients', short: 'Patients' },
  { n: 7, slug: '07-clinical-records', title: 'Clinical records', short: 'Clinical records' },
  { n: 8, slug: '08-video-consultations', title: 'Video consultations & follow-up', short: 'Video calls' },
];
export const by = (n) => SERIES.find((s) => s.n === n);

// Shared demo story carried through the series, so later videos reuse what earlier ones create.
export const DEMO = {
  volunteer: { name: 'Ravi Kulkarni', email: 'ravi.kulkarni@demo.healthapp.test', mobile: '9820012345', password: 'Field-Visit#2026' },
  program: 'Community Wellness 2026',
  project: 'Thane Village Outreach',
  symptom: 'Chronic Cough',
  section: 'Chest and Respiratory',
  medicine: 'Dextromethorphan Syrup',
  patient: { name: 'Asha Patil', file: 'TH-2026-0142', mobile: '9876543210' },
};

export function intro(n, sub, chips = []) {
  const s = by(n);
  return { kicker: `HealthApp Admin · Video ${n} of ${SERIES.length}`, title: s.title, sub, chips };
}

export function outro(n, sub) {
  const next = by(n + 1);
  return next
    ? { kicker: `Up next · Video ${next.n}`, title: next.title, sub }
    : { kicker: 'Series complete', title: 'You’re ready to run HealthApp', sub };
}
