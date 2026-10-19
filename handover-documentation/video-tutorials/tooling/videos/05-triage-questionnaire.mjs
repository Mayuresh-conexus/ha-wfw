import { by, intro, outro, DEMO } from '../series.mjs';

const N = 5;
const Q_BLOOD = 'Have you coughed up any blood?';
const Q_HOW_LONG = 'How long have you had the cough?';

export default {
  ...by(N),
  start: 'admin',
  scenes: [
    {
      say: 'Questions form a branching questionnaire. The answer a patient gives decides which question comes next, so a volunteer with no clinical training can carry out a structured triage in the field.',
      do: (d) => d.card(intro(N, 'Questions belong to a symptom. Each answer either leads to another question or ends the flow.', ['Symptom', 'Question order', 'Answers', 'Next question', 'End of flow'])),
    },
    {
      say: 'The Questions list is usually the largest in the system. Each question shows the symptom it belongs to, and the patient group it applies to.',
      do: async (d) => {
        await d.uncard();
        await d.nav('Questions');
        await d.highlight(d.page.locator('th').filter({ hasText: /^\s*Symptom\s*$/ }).first(), 2500);
        await d.scroll(350, 900);
        await d.pause(600);
        await d.scrollTop(700);
      },
    },
    {
      say: 'Here’s the flow we’ll build for Chronic Cough. First, we ask how long the cough has lasted. Less than three weeks ends the flow. More than three weeks leads to a second question, about coughing up blood.',
      do: (d) => d.card({
        kicker: 'Plan the flow first',
        title: `${Q_HOW_LONG}`,
        sub: '“Less than three weeks” → end of flow.   “More than three weeks” → next question:  “Have you coughed up any blood?”',
        chips: ['Q1 · How long?', 'Q2 · Any blood?', 'Answers → End flow'],
      }),
    },
    {
      say: 'Because each answer points to the next question, build from the end of the flow backwards. You can only link to a question that already exists. So we’ll create the blood question first.',
      do: async (d) => { await d.uncard(); await d.open('New question'); },
    },
    {
      say: 'Gender slash Category decides which patients see this question: male, female, or child. Then choose the symptom it belongs to, and its position with Question Index.',
      do: async (d) => {
        await d.choose('Gender / Category', 'Female');
        await d.choose('Symptom', DEMO.symptom);
        await d.type('Question Index', '2', { delay: 80 });
      },
    },
    {
      say: 'Write the question in the editor. You can use bold, lists, and links if you need them.',
      do: async (d) => { await d.type('Question', Q_BLOOD); },
    },
    {
      say: 'Under Answers, add each possible answer. For each one, Next Question chooses what to ask next. Both answers here end the flow, so we leave them on None.',
      do: async (d) => {
        await d.type('Answer Option', 'Yes');
        await d.highlight(d.field('Next Question'), 2500);
        await d.click('Add to answers', { after: 700 });
        await d.type('Answer Option', 'No', { nth: 1 });
      },
    },
    {
      say: 'Leave the status Active, and create it. The question is saved, ready to be linked from an earlier one.',
      do: async (d) => { await d.toggle('Status', 'Active'); await d.submit('Create'); },
    },
    {
      say: 'Now the opening question. Open New question again, and choose the same category and symptom. This time the question index is one, so it’s asked first. And the question is: how long have you had the cough?',
      do: async (d) => {
        await d.nav('Questions');
        await d.open('New question');
        await d.choose('Gender / Category', 'Female');
        await d.choose('Symptom', DEMO.symptom);
        await d.type('Question Index', '1', { delay: 80 });
        await d.type('Question', Q_HOW_LONG, { delay: 22 });
      },
    },
    {
      say: 'The first answer, Less than three weeks, ends the flow.',
      do: async (d) => { await d.type('Answer Option', 'Less than three weeks'); },
    },
    {
      say: 'The second, More than three weeks, links to the blood question we just created. The list only offers questions for the same symptom, which keeps it short.',
      do: async (d) => {
        await d.click('Add to answers', { after: 700 });
        await d.type('Answer Option', 'More than three weeks', { nth: 1 });
        await d.choose('Next Question', 'blood', { nth: 1 });
        await d.highlight(d.field('Next Question', 1), 3000);
      },
    },
    {
      say: 'Create it, and the branch is complete. On the mobile app, the volunteer is now guided from one question to the next automatically.',
      do: async (d) => { await d.toggle('Status', 'Active'); await d.submit('Create'); },
    },
    {
      say: 'A tip for bigger flows: sketch them on paper first, create all the questions, and then go back and set the Next Question links. It’s much easier than building them in order, and it avoids loops and dead ends.',
      do: async (d) => {
        await d.nav('Questions');
        await d.pause(500);
        await d.click(d.page.locator('th').filter({ hasText: /^\s*Id\s*$/ }).first().locator('button, span').first(), { after: 900 });
        await d.click(d.page.locator('th').filter({ hasText: /^\s*Id\s*$/ }).first().locator('button, span').first(), { after: 900 });
        await d.highlight(d.page.locator('.fi-ta-row').first(), 2500);
      },
    },
    {
      say: 'Next up, managing patients: the people this whole system exists to help.',
      do: (d) => d.card(outro(N, 'Register a patient, record vital signs, attach documents and export the list.')),
      gap: 1.2,
    },
  ],
};
