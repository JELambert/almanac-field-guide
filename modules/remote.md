# remote

> A Surface: it reaches your other surfaces (`web`, `datasette`), and your agent's own sessions,
> from your phone or another machine, over Tailscale, rather than showing anything new itself. The
> reach to the sessions is built to survive a reboot, so being away is not a risk. It also keeps
> one small Signal of its own, an optional local access log.

**Contract:** Surface + Signal (it reaches your other surfaces and your agent's own sessions from your phone over Tailscale, and keeps one small store of its own, an optional access log)
**You provide:** a free Tailscale account.
**Depends on:** core only, plus a free Tailscale account.

## What your agent builds

- A private network (a "tailnet") over Tailscale that links your vault machine and the
  devices you choose directly, with nothing opened to the public internet.
- Guided setup for joining each device you name (a phone, a second laptop) to the tailnet,
  so your machine answers to those devices and to nowhere else.
- Reachability for the local surfaces you run: the `web` and `datasette` modules, which
  listened only on your own machine, now answer on your phone too, still inside the tailnet alone.
- Reach to the agent itself, and durably. A small set of always-on agent sessions that register
  for remote control, so from your phone you can drive the agent that runs your almanac, not only
  read its output. Your machine's scheduler keeps that set alive and brings it back after a reboot,
  so a power cut while you are away no longer locks you out: the machine restarts, comes back to a
  logged-in session, and the sessions return on their own, waiting for you. Idle sessions cost
  nothing; they do work only when you send them a turn.
- An optional small local SQLite access log (which device connected, to what, and when), the
  durable record of who reached in, browsable with the `datasette` module if you add it.

## The command

`/remote` - check that your devices are connected and your always-on agent sessions are up, and
show what on your machine is reachable and from where.

## Notes

- The Tailscale auth key and your device list live in `config.yml` (git-ignored), never in a
  note or in git.
- Adding a device to your tailnet, and exposing a surface to it, is yours to authorize. The
  agent proposes the setup and walks you through it; you run the login and approve each device.
- Private by design: your almanac is reachable to the devices you added and to no one else.
  Nothing is published to the open internet, and nothing leaves your machine unless you send it.
- Durability is the point of the always-on sessions. Reaching a surface is no help if the machine
  is sitting at a login screen after a power cut. Three things have to hold for the reach to survive
  unattended: the machine restarts when power returns, it comes back to a logged-in session (that is
  where the agent's credentials live, so a session can authenticate at all), and the scheduler
  reloads the sessions. Arrange those once and being away stops being a risk. Whether the sessions
  are actually up is a liveness question for your `freshness` Monitor, not something to assume:
  check it at the moment you look, rather than trusting a heartbeat a sleeping machine quietly stops
  sending.
