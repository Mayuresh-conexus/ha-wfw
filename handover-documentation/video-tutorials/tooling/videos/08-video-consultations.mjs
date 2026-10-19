import { by, intro, outro, DEMO } from '../series.mjs';

const N = 8;
export default {
  ...by(N),
  start: 'admin',
  scenes: [
    {
      say: 'When a patient needs to speak to a clinician, you can book a video consultation straight from their record. HealthApp creates the Zoom meeting and notifies everyone involved.',
      do: (d) => d.card(intro(N, 'Book the call from the record, let the system notify everyone, and keep track from the Console.', ['Schedule Call', 'Zoom link', 'Email notifications', 'Status update', 'Upcoming calls'])),
    },
    {
      say: 'Open Asha’s record from the Records list. It opens with everything we added in the previous video.',
      do: async (d) => {
        await d.uncard();
        await d.nav('Records');
        await d.open(d.row(DEMO.patient.name).locator('td').nth(1));
      },
    },
    {
      say: 'Click Schedule Call at the top of the page.',
      do: async (d) => { await d.highlight('Schedule Call', 1500); await d.click('Schedule Call', { after: 900 }); },
    },
    {
      say: 'The patient and volunteer are filled in from the record, so usually you can leave them as they are. Choose the clinician who will take the call.',
      do: async (d) => {
        await d.highlight(d.field('Patient'), 1800);
        await d.pause(1200);
        await d.choose('GP / Doctor', 'Meera');
      },
    },
    {
      say: 'Pick the date, then the start and end time, and give the call a room name, so it’s easy to identify later.',
      do: async (d) => {
        await d.date('Schedule Date', '2026-10-22');
        await d.date('Start Time', '10:30');
        await d.date('End Time', '10:50');
        await d.type('Room Name', 'Asha Patil · cough review', { delay: 30 });
        const st = d.field('Status');
        if (await st.locator('select').count()) {
          const val = await st.locator('select').inputValue();
          if (!val) await d.choose('Status', 'Scheduled');
        }
      },
    },
    {
      say: 'Submit, and three things happen on their own. A Zoom meeting is created and its link is stored on the call. An email goes to the patient, the volunteer, and the clinician, with the time and joining link. And the record’s status changes to Video call Scheduled, unless a clinician has already set a more specific status, which is never overwritten.',
      do: async (d) => {
        await d.submit('Submit');
        await d.pause(2500);
      },
    },
    {
      say: 'This demo system isn’t connected to Zoom, so there’s no link here. The booking itself is always saved, so nothing is lost. If a link or email ever goes missing on your live system, report it to technical support: it usually means a Zoom or mail setting needs attention.',
      do: async (d) => {
        const tabs = d.page.locator('.fi-tabs').last();
        await d.reveal(tabs);
        await d.click(d.page.locator('.fi-tabs-item').filter({ hasText: 'Calls' }).first(), { after: 1500 });
        await d.reveal(d.page.locator('.fi-ta-row').filter({ hasText: 'Meera' }).first());
        await d.highlight(d.page.locator('.fi-ta-row').filter({ hasText: 'Meera' }).first(), 4000);
      },
    },
    {
      say: 'Calls for every patient are listed together under Scheduled Calls. It isn’t in the sidebar, so use the address slash admin slash scheduled calls.',
      do: async (d) => {
        await d.goto('admin/scheduled-calls');
        await d.highlight(d.page.locator('.fi-ta-row').filter({ hasText: DEMO.patient.name }).first(), 3500);
      },
    },
    {
      say: 'And back on the Console, the Upcoming Scheduled Calls panel shows what’s coming up next, with each row linking straight to its record.',
      do: async (d) => {
        await d.nav('Console');
        await d.pause(800);
        const h = d.page.getByText('Upcoming Scheduled Calls').first();
        await d.reveal(h);
        await d.highlight(h.locator('xpath=ancestor::div[contains(@class,"fi-ta") or contains(@class,"fi-wi")][1]'), 4000);
        await d.ref(1, 'Welcome & tour of the panel', 'The Console was introduced in');
      },
    },
    {
      say: 'That’s the complete flow. Users and roles, a programme and its project, reference data and the questionnaire, then a patient, their clinical record, and a video consultation. You’re ready to run HealthApp. Thanks for watching.',
      do: (d) => d.card({
        kicker: 'Series complete',
        title: 'You’re ready to run HealthApp',
        sub: 'Every video, plus a written quick reference, is on the tutorials page.',
        chips: ['1 Tour', '2 Users', '3 Projects', '4 Reference data', '5 Questionnaire', '6 Patients', '7 Records', '8 Video calls'],
      }),
      gap: 1.5,
    },
  ],
};
