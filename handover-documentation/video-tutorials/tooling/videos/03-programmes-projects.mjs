import { by, intro, outro, DEMO } from '../series.mjs';

const N = 3;
export default {
  ...by(N),
  start: 'admin',
  scenes: [
    {
      say: 'Programmes and projects are the backbone of HealthApp. Patients, clinical records, and the volunteers’ work all attach to them, so they’re set up first.',
      do: (d) => d.card(intro(N, 'A programme is the initiative. A project is that programme running in one place, for a set period, with a named team.', ['Programme', 'Project', 'Care team', 'Location', 'Mobile app visibility'])),
    },
    {
      say: 'A programme is a top-level healthcare initiative, for example, a year-long community wellness drive. Let’s create one.',
      do: async (d) => { await d.uncard(); await d.nav('Programs'); await d.click('New Program', { after: 600 }); },
    },
    {
      say: 'Give it a name, set the status to Active so it can be used, and add a short description.',
      do: async (d) => {
        await d.type('Program Name', DEMO.program);
        await d.toggle('Status', 'Active');
        await d.type('Description', 'Primary care and screening camps across Thane district villages.', { delay: 22 });
      },
    },
    {
      say: 'Then click Create. Tip: Create and create another saves this one and opens a fresh form, which is handy when you’re adding several.',
      do: async (d) => {
        await d.highlight(d.modal().locator('button:visible').filter({ hasText: /create another/i }).first(), 2800);
        await d.pause(2600);
        await d.submit('Create');
      },
    },
    {
      say: 'Now the project. A project is that programme running in a particular place, over a particular period, with a particular team. One programme can have many projects.',
      do: async (d) => { await d.nav('Projects'); await d.pause(1500); await d.click('New Project', { after: 600 }); await d.type('Project Name', DEMO.project); await d.toggle('Status', 'Active'); },
    },
    {
      say: 'Next, the team. Doctors slash GP accepts several people. We’ll add Doctor Meera Joshi, the GP we created in the previous video.',
      do: async (d) => { await d.choose('Doctors / GP', 'Meera'); await d.ref(2, 'Users, roles & your account', 'Accounts were created in'); },
    },
    {
      say: 'Volunteer is the field worker who collects data on the mobile app. This one matters: the volunteer named here is the person whose app will show this project.',
      do: async (d) => { await d.choose('Volunteer', 'Ravi'); await d.highlight(d.field('Volunteer'), 3000); },
    },
    {
      say: 'Set the start and end dates, an optional budget, and link it to the programme we just created. The budget is optional, but it helps when you report on the cost of each field operation.',
      do: async (d) => {
        await d.date('Start Date', '2026-10-01');
        await d.date('End Date', '2027-03-31');
        await d.type('Budget', '250000', { delay: 60 });
        await d.choose('Program', 'Community');
      },
    },
    {
      say: 'Location is required. Choose the country, then the state, then the city. Each list narrows as you go, and Other City covers anywhere that isn’t listed.',
      do: async (d) => {
        await d.choose('Country', 'India');
        await d.pause(500);
        await d.choose('State', 'Maharashtra');
        await d.pause(500);
        await d.choose('City', 'Thane');
      },
    },
    {
      say: 'Create the project, and it appears in the list, ready for the field team.',
      do: async (d) => { await d.submit('Create'); await d.highlight(d.row(DEMO.project), 2500); },
    },
    {
      say: 'If a volunteer ever says a project is missing from their app, check three things: they’re named as the project’s volunteer, the project is active, and their own user account is active.',
      do: async (d) => {
        await d.hover(d.row(DEMO.project).locator('td').nth(2));
        await d.pause(1500);
        await d.hover(d.row(DEMO.project).locator('td').last());
      },
    },
    {
      say: 'Next up, clinical reference data: the specialities, symptoms, and medicines that the rest of the system relies on.',
      do: (d) => d.card(outro(N, 'Specialities, body sections, symptoms and the medicine catalogue.')),
      gap: 1.2,
    },
  ],
};
