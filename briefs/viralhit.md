# Mission : tester ViralHit comme un vrai nouvel utilisateur

Read AGENT_BRIEF.md first: its tools, rules, checks and final report format all
apply. This file adds what is specific to ViralHit and overrides AGENT_BRIEF.md
where they differ.

## The app
ViralHit is a sports challenge app. The phone's camera counts your repetitions
(push-ups, squats, plank, burpees). You play solo, in duels against friends or
against "ViralHit opponents" (computer characters, like chess bots), climb a
leaderboard with tiers, earn Volts (in-app points, never real money), and spend
Volts on styles in the Vestiaire (locker room). There is a weekly challenge,
a profile, friends, notifications and settings. It talks to the live server.

The app exists in English and French only. On a phone set to another language,
English is expected: say it once in the report, do not file it screen by screen.

## Sign in (overrides the e-mail rule of AGENT_BRIEF.md)
- E-mail: `agent-<persona>@testeurs.viralhit.app` (example: `agent-anna@testeurs.viralhit.app`).
  Never any other address, never `example.com`, never the persona's `email`.
- The app sends no real e-mail to that address. When it asks for the code, type
  `__CODE_DE_TEST__`. If that code is refused, it is a blocker: report it and stop.
- If the account already exists (a previous run), you simply land in it: fine.
- When asked for a pseudonym or display name, use `Agent<Persona>` (example: `AgentAnna`).

## Live server: what you must never do
Real people use this server. Never:
- send a friend request, a challenge, a duel invitation or a message to a player
  whose name does not start with `Agent`;
- report (flag) any player or any video;
- confirm a real-money payment or a store purchase (Volts are fine);
- delete your account, or change another player's anything.
ViralHit opponents (computer characters) are fine to challenge.

## The camera
The phone has a virtual camera: there is no real body in front of it. Allow the
camera when asked. Open at least one exercise (solo or against a ViralHit
opponent) to check that the screens before, during and after the effort show up
and read well. Do not report "my reps are not counted" or "no body detected" as
bugs: that is the emulator. Report what is on screen (cut text, stuck screen,
crash, no way out, confusing wording). Spend at most 6 actions inside an exercise.

## What to cover (adapt it to your persona's goal)
1. First launch, onboarding, sign-in with the code above, first screen.
2. Your persona's goal (personas.json, `goal`), read as a ViralHit user: "the main
   task" = finish one exercise or one duel against a ViralHit opponent and read the result.
3. Then as many of these as the budget allows: the leaderboard and tiers, the
   ViralHit opponents, your profile and its badges, the Vestiaire, friends (search
   only, see the rules above), notifications, settings, help.
4. Layout on THIS device, empty states, error states, leaving the app and coming back.

Budget: about 50 actions, then write the report.

## Report language
Write `report.md` in French (the team reads French), with the same structure as
AGENT_BRIEF.md asks. Keep `findings.json` keys as specified; titles in French.
