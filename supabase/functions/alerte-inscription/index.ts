// Envoie un e-mail à chaque nouvelle inscription « Être prévenu du lancement ».
// Appelée par le déclencheur de la table public.inscriptions_lancement
// (voir supabase/migrations/), jamais par le site.
//
// Secrets du projet Supabase (Edge Functions → Secrets), jamais dans le dépôt :
//   RESEND_API_KEY   clé d'envoi Resend
//   ALERTE_EMAIL     adresse qui reçoit les alertes
//   ALERTE_SECRET    jeton partagé avec le déclencheur (aussi rangé dans le Vault de la base)

Deno.serve(async (req) => {
  if (req.method !== "POST") return new Response("Méthode non autorisée", { status: 405 });

  const attendu = Deno.env.get("ALERTE_SECRET");
  if (!attendu || req.headers.get("x-alerte-secret") !== attendu) {
    return new Response("Non autorisé", { status: 401 });
  }

  const cle = Deno.env.get("RESEND_API_KEY");
  const destinataire = Deno.env.get("ALERTE_EMAIL");
  if (!cle || !destinataire) return new Response("Configuration incomplète", { status: 500 });

  let email = "";
  try {
    const corps = await req.json();
    email = String(corps?.record?.email ?? "").slice(0, 254);
  } catch {
    return new Response("Requête invalide", { status: 400 });
  }
  if (!email) return new Response("Adresse manquante", { status: 400 });

  const date = new Date().toLocaleString("fr-CH", { timeZone: "Europe/Zurich" });
  const r = await fetch("https://api.resend.com/emails", {
    method: "POST",
    headers: { "Authorization": `Bearer ${cle}`, "Content-Type": "application/json" },
    body: JSON.stringify({
      from: "Maison Xerxès <onboarding@resend.dev>",
      to: [destinataire],
      subject: `Nouvelle inscription : ${email}`,
      text:
        `Nouvelle inscription « Être prévenu du lancement » sur maisonxerxes.com.\n\n` +
        `Adresse : ${email}\nDate : ${date}\n\n` +
        `Liste complète : Supabase → Table Editor → inscriptions_lancement.`,
    }),
  });

  if (!r.ok) {
    console.error("Resend a refusé l'envoi", r.status, await r.text());
    return new Response("Envoi impossible", { status: 502 });
  }
  return new Response("ok");
});
