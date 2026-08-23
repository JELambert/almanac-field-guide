# remote

> A Surface: it reaches your other surfaces (`web`, `datasette`) from your phone or another
> machine, over Tailscale, rather than showing anything new itself. It also keeps one small
> Signal of its own, an optional local access log.

**Contract:** Surface + Signal (it reaches your other surfaces from your phone over Tailscale, and keeps one small store of its own, an optional access log)
**You provide:** a free Tailscale account.
**Depends on:** core only, plus a free Tailscale account.

## What your agent builds

- A private network (a "tailnet") over Tailscale that links your vault machine and the
  devices you choose directly, with nothing opened to the public internet.
- Guided setup for joining each device you name (a phone, a second laptop) to the tailnet,
  so your machine answers to those devices and to nowhere else.
- Reachability for the local surfaces you run: the `web` and `datasette` modules, which
  listened only on your own machine, now answer on your phone too, still inside the tailnet alone.
- An optional small local SQLite access log (which device connected, to what, and when), the
  durable record of who reached in, browsable with the `datasette` module if you add it.

## The command

`/remote` - check that your devices are connected, and show what on your machine is reachable
and from where.

## Notes

- The Tailscale auth key and your device list live in `config.yml` (git-ignored), never in a
  note or in git.
- Adding a device to your tailnet, and exposing a surface to it, is yours to authorize. The
  agent proposes the setup and walks you through it; you run the login and approve each device.
- Private by design: your almanac is reachable to the devices you added and to no one else.
  Nothing is published to the open internet, and nothing leaves your machine unless you send it.
