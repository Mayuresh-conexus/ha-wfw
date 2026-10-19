import { by, intro, outro, DEMO } from '../series.mjs';

const N = 4;
export default {
  ...by(N),
  start: 'admin',
  scenes: [
    {
      say: 'Reference data is the vocabulary the rest of HealthApp uses: medical specialities, body sections, symptoms, and the medicine catalogue. Set it up once, and every form, questionnaire and record draws on it.',
      do: (d) => d.card(intro(N, 'The lists that power the mobile questionnaire and the clinician’s medicine choices.', ['Specialities', 'Body sections', 'Symptoms', 'Critical flag', 'Medicines'])),
    },
    {
      say: 'Specialities are the medical disciplines, such as cardiology or paediatrics, used for reference across the system. Adding one takes seconds: a name and a status. Here, we’ll add pulmonologists, the specialists for lung and breathing conditions.',
      do: async (d) => {
        await d.uncard();
        await d.nav('Specialities');
        await d.click('New Speciality', { after: 600 });
        await d.type('Speciality Name', 'Pulmonologists');
        await d.toggle('Status', 'Active');
        await d.submit('Create');
      },
    },
    {
      say: 'Symptoms are grouped by body section, such as head and face, or chest and respiratory. Body sections don’t appear in the sidebar; you’ll find them at the address slash admin slash body sections.',
      do: async (d) => {
        await d.goto('admin/body-sections');
        await d.highlight(d.row('Chest and Respiratory'), 3500);
        await d.hover(d.row('Chest and Respiratory').locator('td').nth(2));
      },
    },
    {
      say: 'Symptoms drive the questionnaire that volunteers work through on the mobile app. Let’s add one.',
      do: async (d) => { await d.nav('Symptoms'); await d.click('New Symptom', { after: 600 }); },
    },
    {
      say: 'Give it a name, choose the body section it belongs to, and optionally add a tag for grouping. We’ll call ours Chronic Cough, in the chest and respiratory section.',
      do: async (d) => {
        await d.type('Symptom Name', DEMO.symptom);
        await d.choose('Body Sections', 'Chest');
        await d.type('Tag', 'respiratory');
      },
    },
    {
      say: 'Keep it Active. The Critical switch flags a symptom for urgent clinical attention whenever a patient reports it. A cough on its own isn’t critical, so we’ll leave it set to No.',
      do: async (d) => {
        await d.toggle('Active', 'Active');
        await d.highlight(d.field('Critical'), 3500);
        await d.toggle('Critical', 'No');
        await d.pause(1200);
        await d.submit('Create');
      },
    },
    {
      say: 'Next, the medicine catalogue: the list clinicians choose from when they review a record.',
      do: async (d) => { await d.nav('Medicines'); await d.click('New medicine', { after: 600 }); },
    },
    {
      say: 'Each medicine is linked to one or more symptoms. That link is what lets the system suggest relevant medicines when a clinician reviews a record for those symptoms.',
      do: async (d) => {
        await d.choose('Symptoms', DEMO.symptom);
        await d.highlight(d.field('Symptoms'), 2500);
        await d.ref(7, 'Clinical records', 'Medicines are prescribed in');
      },
    },
    {
      say: 'Then enter the name, the type, and the usual dosage, and make sure it’s active. Here, a cough syrup, at ten millilitres per dose.',
      do: async (d) => {
        await d.type('Name', DEMO.medicine);
        await d.choose('Type', 'Syrup');
        await d.type('Dosage', '10 ml');
        await d.highlight(d.field('Is active'), 1500);
        await d.submit('Create');
      },
    },
    {
      say: 'A final word on all reference data: if something is no longer needed, set it to Inactive instead of deleting it. Deleting can break the records that already point to it, and it can’t be undone from the panel.',
      do: async (d) => {
        await d.highlight(d.row(DEMO.medicine), 3000);
        await d.hover(d.row(DEMO.medicine).locator('td').last());
        await d.pause(2500);
      },
    },
    {
      say: 'Next up, the triage questionnaire, where our new symptom gets its questions.',
      do: (d) => d.card(outro(N, 'Build a branching set of questions that guides volunteers through a structured triage.')),
      gap: 1.2,
    },
  ],
};
