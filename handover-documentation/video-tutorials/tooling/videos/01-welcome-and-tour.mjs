import { BASE, artisan } from '../engine.mjs';
import { by, intro, outro } from '../series.mjs';

const N = 1;
export default {
  ...by(N),
  // no auto-login: this video shows signing in
  async setup(page) {
    await artisan('cache:clear'); // resets the sign-in throttle so the on-camera login succeeds
    await page.goto(`${BASE}/admin/login`, { waitUntil: 'networkidle' }); },
  scenes: [
    {
      say: 'Welcome to HealthApp Admin. In this short series, you’ll learn how to run the whole platform, from setting up a programme, to reviewing clinical records and booking video consultations. This first video is a quick tour, so you know your way around.',
      do: (d) => d.card(intro(N, 'Signing in, the Operations Console, and the list screens you’ll use everywhere.', ['Sign in', 'Console', 'Sidebar', 'List screens', 'Profile'])),
    },
    {
      say: 'Everything starts at your site’s address, followed by slash admin. Enter the email address and password your administrator gave you.',
      do: async (d) => {
        await d.uncard();
        await d.click(d.page.locator('input[type=email]'), { dx: 0.2 });
        await d.keys('admin@example.com');
        await d.click(d.page.locator('input[type=password]'), { dx: 0.2 });
        await d.keys('password', { delay: 60 });
      },
    },
    {
      say: 'For security, sign-in is limited to five attempts every ten minutes. If you ever forget your password, the reset link emails you a new one.',
      do: async (d) => {
        await d.highlight(d.page.locator('a:visible').filter({ hasText: /forgot/i }).first(), 2600);
        await d.pause(2600);
        await d.click(d.page.locator('button[type=submit]'), { after: 0 });
        await d.settle();
      },
    },
    {
      say: 'This is the Operations Console, your home screen. The overview cards show live figures, like total patients, new registrations, active projects, scheduled calls, and the size of your care team. They refresh on their own, so there’s no need to reload.',
      do: async (d) => {
        await d.pause(1800);
        await d.highlight(d.page.locator('.fi-wi-stats-overview-stats-ctn').first(), 5000, 8);
        await d.hover(d.page.getByText('Scheduled Calls', { exact: true }).first());
      },
    },
    {
      say: 'Below that, the trend charts show patient registrations and clinical records logged over the last twelve months.',
      do: async (d) => { await d.pause(400); await d.scroll(520, 900); await d.hover(d.page.getByText('Patient Registrations').first()); },
    },
    {
      say: 'Further down, Clinical Operations shows the case mix, volunteer workload, the most recent records, and upcoming calls. These panels are the fastest way into your day’s work.',
      do: async (d) => {
        await d.scroll(700, 1000);
        await d.pause(1200);
        await d.scroll(650, 1000);
        await d.hover(d.page.getByText('Upcoming Scheduled Calls').first());
        await d.ref(7, 'Clinical records', 'Records are covered in', 4000);
      },
    },
    {
      say: 'On the left is the sidebar. It lists every area you can access, and the number beside each one tells you how many items it holds. What you see depends on your role, which we’ll cover in the next video.',
      do: async (d) => {
        await d.scrollTop(700);
        await d.highlight(d.page.locator('.fi-sidebar-nav').first(), 4500, 2);
        await d.hover(d.page.locator('.fi-sidebar-item-button').filter({ hasText: 'Patients' }).first());
        await d.pause(900);
        await d.ref(2, 'Users, roles & your account', 'Roles are explained in');
      },
    },
    {
      say: 'Every list screen in the system works the same way, so let’s learn it once. Here’s Specialities.',
      do: (d) => d.nav('Specialities'),
    },
    {
      say: 'At the top right, New creates an item. The search box filters as you type, the funnel opens filters, and the columns button lets you show or hide columns.',
      do: async (d) => {
        await d.pause(300);
        await d.highlight('New Speciality', 1500); await d.hover('New Speciality'); await d.pause(900);
        const s = d.page.locator('.fi-ta-search-field').first();
        await d.highlight(s, 1500); await d.hover(s); await d.pause(1000);
        const f = d.page.locator('button:visible').filter({ hasText: /^\s*Filter/ }).first();
        await d.highlight(f, 1300); await d.hover(f); await d.pause(900);
        const c = d.page.locator('button:visible').filter({ hasText: /Toggle columns/ }).first();
        await d.highlight(c, 1300); await d.hover(c);
      },
    },
    {
      say: 'Let’s search for cardio. The table narrows instantly, with no need to press enter.',
      do: async (d) => { await d.search('cardio'); },
    },
    {
      say: 'Each row has Edit and Delete actions. Simpler areas like this one open a quick pop-up, while larger ones, such as patients and records, open a full page.',
      do: async (d) => {
        await d.rowAction('Cardiologists', 'Edit');
        await d.pause(600);
      },
    },
    {
      say: 'One habit worth building early: set things to Inactive, rather than deleting them. Inactive items disappear from selection lists, but the records that already use them keep working.',
      do: async (d) => {
        await d.highlight(d.modal().locator('.fi-fo-toggle-buttons, .fi-fo-field-wrp').last(), 3500);
        await d.pause(3800);
        await d.click(d.modal().locator('button:visible').filter({ hasText: /^\s*Cancel\s*$/ }).first(), { after: 300 });
        await d.clearSearch();
      },
    },
    {
      say: 'Finally, your avatar in the top right opens the user menu. From here you can edit your profile, and sign out when you’re done, especially on a shared computer.',
      do: async (d) => {
        await d.click(d.page.locator('button[aria-label="User menu"]').first(), { after: 500 });
        await d.hover(d.page.locator('.fi-dropdown-list-item:visible').filter({ hasText: /profile/i }).first());
        await d.pause(1300);
        await d.hover(d.page.locator('.fi-dropdown-list-item:visible').filter({ hasText: /sign out/i }).first());
        await d.pause(1000);
        await d.page.keyboard.press('Escape');
      },
    },
    {
      say: 'That’s the tour. Next up, users, roles, and your account. Before anyone else can work in the system, they need an account and the right role.',
      do: (d) => d.card(outro(N, 'Create accounts for doctors, GPs and volunteers, understand roles, and secure your own account.')),
      gap: 1.2,
    },
  ],
};
