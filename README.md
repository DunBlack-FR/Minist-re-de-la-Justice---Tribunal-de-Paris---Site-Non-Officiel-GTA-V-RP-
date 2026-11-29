# Tribunal de Paris — publication GitHub Pages

Ce dossier est publiable comme site statique. **`index.html` est à la racine** et les ressources attendues sont dans `assets/`.

## Publier

1. Dans le dépôt, la branche et le dossier réellement publiés (ou le dossier source/artifact utilisé par le workflow Pages), placez le contenu complet de ce dossier à la racine voulue, en conservant exactement les noms et la casse. Ne vous fiez pas à une autre copie locale ou au prototype HTML autonome.
2. Avant publication, modifiez le `supabase-config.js` à la racine publiée, au même niveau que `index.html` et `app.js`. Remplacez ses deux valeurs fictives par l’URL du projet Supabase et sa clé publique `anon` ou `publishable` correspondante. N’incluez jamais de clé `service_role` ni aucun secret serveur dans un fichier web. La clé `anon`/`publishable` est publique par conception; utilisez celle du bon projet et fondez la protection sur Auth, RLS et les politiques Storage — jamais sur la confidentialité de cette clé.
3. Faites un commit et un push vers la branche attendue. Dans **Settings → Pages**, confirmez la source (branche et dossier, ou workflow). Attendez **Actions/Deployments** et vérifiez que le workflow du dernier commit est réussi avant d’ouvrir l’URL affichée par GitHub.
4. Dans les outils développeur, onglet **Network/Réseau**, cochez **Disable cache**, rechargez sans cache et contrôlez les réponses de `index.html`, `app.js`, `supabase-config.js` et les assets. Inspectez localement la réponse de configuration sans en partager les valeurs. Pour un dépôt de projet, l’URL inclut le nom du dépôt; les chemins relatifs du site sont prévus pour ce préfixe.
5. Si vous choisissez plutôt `/docs`, il faut placer **tout le site** dans `/docs` et choisir ce dossier dans Pages. Ne publiez pas seulement le HTML sans CSS, scripts et `assets/`.

## À propos du 404

Dans l’état local vérifié, le point d’entrée existe bien sous le nom exact `index.html` à la racine. Les images étaient en revanche référencées sous `assets/` alors qu’elles étaient auparavant à la racine; elles ont été copiées dans `assets/` pour satisfaire ces références. Ce défaut aurait cassé les images, mais **n’explique pas à lui seul un 404 sur la page d’accueil**. Un 404 à l’URL Pages est donc plus probablement lié au dépôt/à la branche ou au répertoire de publication Pages, à l’absence de déploiement réussi, ou à une URL d’accès erronée. Je n’ai pas accès aux réglages distants du dépôt et ne peux pas les corriger ni confirmer la cause distante.

## Parcours de création de compte

Depuis la fenêtre d’accès de l’accueil, « Créer un compte complet » conduit à `connexion.html?mode=register`, où le choix du type de compte et ses champs conditionnels sont visibles. La fenêtre d’accueil ne porte plus de formulaire d’inscription réduit à l’adresse courriel et au mot de passe. Les détails du diagnostic et des champs sont consignés dans `SETUP.md`. Les options Citoyen, Professionnel MJL et Service de l’État sont présentes, en plus des profils déclaratifs RH de service et Entreprise conservés pour compatibilité. Le code affiché MJL est exclusivement le substitut de démonstration public fictif `MJL-DEMO-PUBLIC`, sans privilège et sans rôle attribué côté client.

## Comptes, autorisations et limites

Le flux reconstruit de `connexion.html` distingue Citoyen, Professionnel de la Justice (déclaratif), Services de l’État (NIGEND fictif pour Gendarmerie, matricule fictif pour Police/Sapeurs-Pompiers, identifiant fictif pour SAMU) et RH d’un service, plus Entreprise. Le champ MJL affiche uniquement `MJL-DEMO-PUBLIC`, substitut fictif/demo-only/public et non le véritable code (aucun code réel n’est intégré); son garde-fou RP côté navigateur est contournable, non persisté et sans aucun privilège; un appel Auth direct n’obtient lui non plus aucun rôle. Les profils déclaratifs sont gérés par le trigger de `schema.sql`, qui force le rôle global initial `viewer`. Un accès RH n’est accordé qu’après validation SQL d’une invitation à usage unique, expirante et stockée hashée; les habilitations sont limitées par service. Le roster et son lien email confirmé sont implémentés par les RPC/triggers SQL et les règles RLS existants. Étapes, limites et tests requis : `SETUP.md`. Avant toute auth, configurez `supabase-config.js` avec URL et clé publique anon/publishable, puis appliquez/révisez `schema.sql`.

Le site est strictement une application de jeu de rôle : aucun statut officiel ou identité n’est vérifié. GitHub Pages n’est qu’un hébergement statique. Ne publiez jamais de clé service_role ou secret et ne saisissez aucune donnée réelle de tribunal, d’agent ou de dossier. Aucun projet distant n’a été configuré ni testé depuis cette copie.
