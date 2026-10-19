import { by, intro, outro, DEMO } from '../series.mjs';

const N = 7;
export default {
  ...by(N),
  start: 'admin',
  scenes: [
    {
      say: 'A record is a single clinical encounter with a patient. This is where the daily clinical work happens: volunteers submit records from the field, and doctors and GPs review them here.',
      do: (d) => d.card(intro(N, 'Everything from the earlier videos comes together here: the patient, the project, the care team and the medicine catalogue.', ['Patient summary', 'Care team', 'Status', 'Prescriptions', 'Comments'])),
    },
    {
      say: 'The Records list shows the newest first. Use the filter to see one patient’s complete history, and Export records to download a CSV for reporting.',
      do: async (d) => {
        await d.uncard();
        await d.nav('Records');
        const f = d.page.locator('button:visible').filter({ hasText: /^\s*Filter/ }).first();
        await d.highlight(f, 2000); await d.hover(f); await d.pause(1500);
        await d.highlight('Export records', 2000); await d.hover('Export records');
      },
    },
    {
      say: 'Click New record, and start by choosing the patient. It’s the only required field. Start typing a name to search.',
      do: async (d) => { await d.open('New record'); await d.choose('Patient', DEMO.patient.name); },
    },
    {
      say: 'Choosing a patient loads the Patient Summary. Open it to see their details and uploaded documents, so their history is to hand while you work.',
      do: async (d) => {
        await d.click(d.page.locator('.fi-section-header').filter({ hasText: 'Patient Summary' }).first(), { after: 900 });
        await d.scroll(380, 900);
        await d.pause(1200);
        await d.ref(6, 'Managing patients', 'Asha was registered in');
      },
    },
    {
      say: 'Now assign the care team. Each list only offers people who hold that role: doctors, GPs, and the volunteer. Here, Doctor Naresh Trehan as the doctor, Doctor Meera Joshi as the GP, and Ravi as the volunteer.',
      do: async (d) => {
        await d.click(d.page.locator('.fi-section-header').filter({ hasText: 'Patient Summary' }).first(), { after: 600 });
        await d.choose('Doctors', 'Naresh');
        await d.choose('GP', 'Meera');
        await d.choose('Volunteer', 'Ravi');
        await d.ref(2, 'Users, roles & your account', 'Roles are explained in');
      },
    },
    {
      say: 'Link the record to its project and programme, so it counts towards the right field operation. Both lists show what we set up in the programmes and projects video.',
      do: async (d) => {
        await d.choose('Project', 'Thane');
        await d.choose('Program', 'Community');
        await d.ref(3, 'Programmes & projects', 'Set up in');
      },
    },
    {
      say: 'Select medicines from the catalogue. Here, the cough syrup we added to the catalogue earlier.',
      do: async (d) => { await d.choose('Medicines', 'Dextro'); },
    },
    {
      say: 'Status tells everyone what needs to happen next, so keep it current. The options run from Normal and Critical, through Medicine Prescribed and Required Additional Reports, to Treatment Complete.',
      do: async (d) => {
        const wrap = d.field('Status');
        await d.click(wrap.locator('.choices__inner'), { dx: 0.35, after: 600 });
        await d.highlight(wrap.locator('.choices__list--dropdown'), 3500, 2);
        await d.pause(3000);
        await d.click(wrap.locator('.choices__item--choice').filter({ hasText: /^\s*Medicine Prescribed\s*$/ }).first(), { after: 400 });
      },
    },
    {
      say: 'Add a record type, free-text notes, and any attachments, such as scans or lab reports. Write notes for the next person who opens the record. Then click Create.',
      do: async (d) => {
        await d.type('Record Type', 'Follow-up consultation', { delay: 26 });
        await d.type('Notes', 'Productive cough for four weeks, evening fever. Chest clear. Rule out TB: sputum test requested.', { delay: 16 });
        await d.submit('Create');
      },
    },
    {
      say: 'Once a record is saved, three panels appear below the form: Calls, Prescriptions, and Comments.',
      do: async (d) => {
        await d.pause(400);
        const tabs = d.page.locator('.fi-tabs').last();
        await d.reveal(tabs);
        await d.pause(900);
        await d.highlight(tabs, 2500);
      },
    },
    {
      say: 'Open the Prescriptions tab, and click New record prescription. A short form opens in a pop-up.',
      do: async (d) => {
        await d.click(d.page.locator('.fi-tabs-item').filter({ hasText: 'Prescriptions' }).first(), { after: 1200 });
        await d.click('New record prescription', { after: 700 });
      },
    },
    {
      say: 'Add the medicine name, the dosage, how often to take it, and any instructions for the patient. Then click Create, and the prescription is listed on the record, for the whole care team to see.',
      do: async (d) => {
        await d.type('Medicine Name', DEMO.medicine, { delay: 22 });
        await d.type('Dosage', '10 ml', { delay: 50 });
        await d.type('Frequency', 'Three times a day', { delay: 20 });
        await d.type('Instructions', 'Take after meals for five days.', { delay: 16 });
        await d.submit('Create');
      },
    },
    {
      say: 'Comments are a running discussion between the care team. Use them to hand a case over, rather than email, so the conversation stays attached to the record. Each comment shows who added it, and when.',
      do: async (d) => {
        await d.click(d.page.locator('.fi-tabs-item').filter({ hasText: 'Comment' }).first(), { after: 1200 });
        await d.click('Add Comment', { after: 700 });
        await d.type('Comment', 'Ravi: please collect a sputum sample at Thursday’s visit.', { delay: 14 });
        await d.submit('Create');
      },
    },
    {
      say: 'When the episode of care is finished, Mark Treatment Complete at the top of the page sets the final status in one click.',
      do: async (d) => {
        await d.scrollTop(800);
        const b = d.page.locator('button:visible').filter({ hasText: /Mark Treatment Complete/ }).first();
        if (await b.count()) { await d.highlight(b, 3000); await d.hover(b); }
        else { await d.highlight('Schedule Call', 3000); }
      },
    },
    {
      say: 'Next up, video consultations: booking a call with Asha straight from this record.',
      do: (d) => d.card(outro(N, 'Schedule a Zoom consultation, notify everyone, and follow up from the Console.')),
      gap: 1.2,
    },
  ],
};
