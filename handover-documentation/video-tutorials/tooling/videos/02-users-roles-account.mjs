import { by, intro, outro, DEMO } from '../series.mjs';

const N = 2;
const GP = { name: 'Dr. Meera Joshi', email: 'meera.joshi@demo.healthapp.test', mobile: '9820054321', password: 'Meera-GP-Thane#26' };
const V = DEMO.volunteer;

export default {
  ...by(N),
  start: 'admin',
  scenes: [
    {
      say: 'In this video, we’ll set up the people who use HealthApp. We’ll look at the roles, create accounts for a GP and a field volunteer, and see how permissions are controlled.',
      do: (d) => d.card(intro(N, 'Who does what, creating accounts, linking volunteers to their GP, and managing roles.', ['Roles', 'New user', 'Volunteer ↔ GP link', 'Permissions', 'Your profile'])),
    },
    {
      say: 'Users live under Filament Shield, at the bottom of the sidebar. This list shows every account, the roles it holds, and whether it’s active.',
      do: async (d) => { await d.uncard(); await d.nav('Users'); },
    },
    {
      say: 'There are five roles. Super admins have full access. Admins handle day-to-day administration. Doctors and GPs review clinical records and take video calls. And volunteers work in the field, using the mobile app, rather than this panel.',
      do: async (d) => {
        await d.highlight(d.page.locator('th').filter({ hasText: /^\s*Roles\s*$/ }).first(), 4000);
        await d.hover(d.page.locator('th').filter({ hasText: /^\s*Roles\s*$/ }).first());
        await d.pause(4200);
        await d.hover(d.row('Mayuresh Mhatre').locator('td').nth(4));
      },
    },
    {
      say: 'Let’s add a GP. Click New user, then enter their name, email address, and mobile number. The email address is what they’ll sign in with, so it’s worth double-checking.',
      do: async (d) => {
        await d.open('New user');
        await d.type('Name', GP.name);
        await d.type('Email', GP.email, { delay: 26 });
        await d.type('Mobile', GP.mobile, { delay: 45 });
      },
    },
    {
      say: 'Set an initial password. It must be at least twelve characters, with upper and lower case letters, a number, and a symbol. Passwords that appear in public data breaches are rejected too.',
      do: async (d) => { await d.type('Password', GP.password, { delay: 55 }); await d.highlight(d.field('Password'), 3500); },
    },
    {
      say: 'Now the most important field: Roles. This decides everything the person can see and do. We’ll choose GP.',
      do: async (d) => { await d.pause(1500); await d.choose('Roles', 'gp'); },
    },
    {
      say: 'Leave Active Status switched on, so they can sign in, and click Create. As it saves, the system checks the password against known data breaches, so this can take a moment.',
      do: async (d) => {
        await d.highlight(d.field('Active Status'), 2000);
        await d.hover(d.field('Active Status').locator('button[role=switch]'));
        await d.pause(1200);
        await d.submit('Create');
      },
    },
    {
      say: 'Next, a field volunteer. The form is the same, but for volunteers we also link the doctor or GP they work with. We’ll enter Ravi Kulkarni’s name, email, mobile number, and a starting password, which he can change from his profile after signing in.',
      do: async (d) => {
        await d.nav('Users');
        await d.open('New user');
        await d.type('Name', V.name);
        await d.type('Email', V.email, { delay: 22 });
        await d.type('Mobile', V.mobile, { delay: 40 });
        await d.type('Password', V.password, { delay: 45 });
      },
    },
    {
      say: 'Choose the volunteer role, then use Doctors slash GP to link Ravi to Doctor Meera Joshi. She’s the clinician who’ll review the patients he registers.',
      do: async (d) => {
        await d.choose('Roles', 'volunteer');
        await d.choose('Doctors / GP', 'Meera');
        await d.highlight(d.field('Doctors / GP'), 2500);
      },
    },
    {
      say: 'Create the account. In the next video, we’ll assign Ravi to a project, which is what makes it appear in his mobile app.',
      do: async (d) => {
        await d.submit('Create');
        await d.ref(3, 'Programmes & projects', 'Ravi is assigned to a project in');
      },
    },
    {
      say: 'Back on the list, both new accounts appear with their roles.',
      do: async (d) => {
        await d.nav('Users');
        await d.highlight(d.row(V.name), 2600);
        await d.hover(d.row(GP.name).locator('td').nth(1));
      },
    },
    {
      say: 'When someone leaves, don’t delete their account. Open it and switch Active Status off instead. That blocks access immediately, while keeping their name against the records and comments they created.',
      do: async (d) => {
        await d.hover(d.row(V.name).locator('a:visible, button:visible').filter({ hasText: /^\s*Edit\s*$/ }).first());
        await d.pause(900);
        await d.highlight(d.page.locator('th').filter({ hasText: /^\s*Active\s*$/ }).first(), 3500);
      },
    },
    {
      say: 'Roles are managed here. Each one shows how many permissions it carries.',
      do: async (d) => { await d.nav('Roles'); await d.highlight(d.page.locator('th').filter({ hasText: 'Permissions' }).first(), 2500); },
    },
    {
      say: 'Opening a role shows its permissions, grouped by area. For each area you can allow view, create, update, delete and more, and Select all grants everything in that group.',
      do: async (d) => {
        await d.open(d.row('volunteer').locator('td').nth(1));
        await d.pause(600);
        await d.scroll(420, 900);
        await d.highlight(d.page.locator('.fi-section:visible').nth(1), 3500);
      },
    },
    {
      say: 'Changes take effect immediately for everyone with that role. To be safe, create a new role, move one person across, and test it first.',
      do: async (d) => { await d.scroll(380, 900); await d.pause(1200); await d.scrollTop(); },
    },
    {
      say: 'Finally, your own account. Open the avatar menu and choose Profile. Here you can update your name, your email address, and your password. Leave the password blank if you’re only changing your name or email.',
      do: async (d) => {
        await d.click(d.page.locator('button[aria-label="User menu"]').first(), { after: 450 });
        await d.open(d.page.locator('.fi-dropdown-list-item:visible').filter({ hasText: /profile/i }).first());
        await d.highlight(d.field('New password'), 3000);
      },
    },
    {
      say: 'Next up, programmes and projects, where Ravi and Doctor Meera get their first assignment.',
      do: (d) => d.card(outro(N, 'Create a programme, then a project that brings the place, the dates and the care team together.')),
      gap: 1.2,
    },
  ],
};
