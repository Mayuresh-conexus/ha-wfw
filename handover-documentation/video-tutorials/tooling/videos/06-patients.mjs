import { by, intro, outro, DEMO } from '../series.mjs';

const N = 6;
const P = DEMO.patient;

export default {
  ...by(N),
  start: 'admin',
  scenes: [
    {
      say: 'Patients are usually registered by volunteers on the mobile app, but you can add, review and correct them here too. In this video, we’ll register a patient from start to finish.',
      do: (d) => d.card(intro(N, 'Register a patient, capture vital signs, attach test results, and export the list.', ['Required fields', 'Unique file number', 'Vital signs', 'Documents', 'CSV export'])),
    },
    {
      say: 'The Patients list shows the newest patients first. Search by name or file number, and use Export patients to download the list as a CSV file you can open in Excel.',
      do: async (d) => {
        await d.uncard();
        await d.nav('Patients');
        await d.highlight(d.page.locator('.fi-ta-search-field').first(), 2000);
        await d.pause(1800);
        await d.highlight('Export patients', 2500);
        await d.hover('Export patients');
      },
    },
    {
      say: 'Click New patient. Name, file number, gender, and preferred physician are required. Each file number must be unique, so agree a numbering convention with your team before you start.',
      do: async (d) => {
        await d.open('New patient');
        await d.type('Name', P.name);
        await d.type('Filenumber', P.file, { delay: 55 });
        await d.highlight(d.field('Filenumber'), 2500);
      },
    },
    {
      say: 'Add contact details and date of birth, then the patient’s gender.',
      do: async (d) => {
        await d.type('Mobile', P.mobile, { delay: 40 });
        await d.date('Date of Birth', '1984-06-12');
        await d.choose('Gender', 'Female');
      },
    },
    {
      say: 'Reason to visit, and family health history, give the reviewing clinician context before they open a record.',
      do: async (d) => {
        await d.type('Reason To Visit', 'Cough for four weeks, mild fever in the evenings.', { delay: 22 });
        await d.type('Family Health Reason', 'Mother treated for tuberculosis in 2019.', { delay: 22 });
      },
    },
    {
      say: 'Preferred Physician records whether the patient would rather see a male or a female clinician.',
      do: async (d) => {
        await d.type('Occupation', 'Farm worker');
        await d.choose('Preferred Physician', 'Female');
      },
    },
    {
      say: 'Test results can be typed in, and the original document attached. Drag a file onto the box, or click Browse to pick one. Images and PDFs up to five megabytes are accepted.',
      do: async (d) => {
        await d.type('Malaria Test', 'Rapid test negative, 14 October.', { delay: 24 });
        await d.upload('Malaria Test Upload', 'malaria-rdt-result.png');
        await d.highlight(d.field('Malaria Test Upload'), 2500);
      },
    },
    {
      say: 'Further down, record the vital signs: blood pressure, heart rate, temperature, oxygen saturation, height, and weight.',
      do: async (d) => {
        await d.type('Blood Pressure', '128/84', { delay: 50 });
        await d.type('Heart Rate', '88', { delay: 60 });
        await d.type('Temperature', '37.8', { delay: 60 });
        await d.type('Oxygen Saturation', '95', { delay: 60 });
        await d.type('Height', '158', { delay: 60 });
        await d.toggle('Height Unit', 'CM');
        await d.type('Weight', '54', { delay: 60 });
        await d.toggle('Weight Unit', 'KG');
      },
    },
    {
      say: 'Add lifestyle details, keep the status Active, and click Create. If a required field is missing, it’s highlighted in red with a message underneath, so you can fix it and save again.',
      do: async (d) => {
        await d.toggle('Drinks Alcohol', 'No');
        await d.toggle('Smoking', 'No');
        await d.toggle('Status', 'Active');
        await d.submit('Create');
      },
    },
    {
      say: 'Asha now appears in the patient list. Searching by her file number finds her instantly.',
      do: async (d) => {
        await d.nav('Patients');
        await d.search(P.file);
        await d.highlight(d.row(P.name), 2500);
      },
    },
    {
      say: 'Next, we’ll open a clinical record for Asha, where her details, documents and history all come together.',
      do: async (d) => { await d.ref(7, 'Clinical records', 'Asha’s first record is created in'); await d.pause(2500); await d.clearSearch(); },
    },
    {
      say: 'Next up, clinical records: where the day-to-day clinical work happens.',
      do: (d) => d.card(outro(N, 'Create a record, assign the care team, prescribe, and hand over with comments.')),
      gap: 1.2,
    },
  ],
};
