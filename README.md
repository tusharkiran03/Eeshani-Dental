# Eeshani Dental - Android app

Offline clinic manager for Eeshani Dental, Maxillofacial & Orthodontic Centre, Mahmudabad.
Patients, prescriptions (with tooth chart), appointments with calendar, follow-ups, billing,
lab work, expenses, doctors, procedures. Data is stored on the phone.

## Get the APK (no computer tools needed)
1. Create a free account at github.com, then **New repository** (name: `eeshani-dental`, set it to **Private**).
2. Upload ALL files from this folder (keep the folder structure, including `.github/workflows/build-apk.yml`
   and the `native` folder). On the repo page: **Add file > Upload files**.
   If the `.github` folder does not upload, use **Add file > Create new file**, type
   `.github/workflows/build-apk.yml` as the name and paste the file's text.
3. Open the **Actions** tab. Click **Build Android APK** > **Run workflow** (it also runs after each upload).
4. Wait about 5 minutes for a green tick. Open that run and download **Eeshani-Dental-APK** from *Artifacts*.
5. Unzip, copy `app-debug.apk` to your phone and open it. Allow "Install unknown apps" when asked.

## Using the app
- **Prescription:** More > Prescriptions > + Prescription (or open a patient > New prescription).
  Tick complaints, tap teeth on the chart, write diagnosis and treatment, then **Save and print**.
- **Print / PDF:** tap **Print** (top), or Print inside a patient, prescription or receipt.
  In Android's print screen choose **Save as PDF** in the printer list to make a PDF.
- **Theme colour and clinic details:** More > Clinic settings and theme.
- **Doctors:** More > Doctor schedule > "Add Dr. Marish Maurya and Dr. Swati Srivastava" (Mon, Wed, Sat).

## Visiting other clinics
- **More > Visiting clinics > + Clinic:** add each clinic (name, address, colour, how you are paid).
- **More > Visiting schedule > + Visit:** add a weekly or one-day visit. It appears on the Appointments > Calendar
  (coloured dots) and on the Home screen ("Today you are at"). The app warns about clashes with Eeshani hours,
  other visits and booked appointments. Use "Skip day" for a single cancelled date. Add leave the same way.
- **Switch clinic:** use the selector at the top. Each clinic has its own patients, prescriptions, bills and
  expenses, kept separate from Eeshani. Your existing Eeshani records are unchanged.
- **Visit earnings:** More > Visit earnings shows visits, patients seen and your earning per clinic.
  Record money received with + Payout.
- **Phone calendar:** Visiting schedule > Export to phone calendar (.ics), then open it with Google Calendar.
- **Backup:** Backup saves only the clinic currently selected. Restore it while the same clinic is selected.
  Back up Eeshani and each visiting clinic separately.

## Security features
- **PIN lock:** More > Clinic settings and theme > App lock > Set PIN (4-8 digits). The app locks after 2 minutes
  of no use, or as soon as you leave it, as you choose. After 5 wrong PINs it makes you wait.
  **If you forget the PIN, the only way in is to clear the app's data, which erases the records on that phone.**
- **Staff PIN:** after setting your own PIN, add a second PIN for a receptionist (App lock > Set staff PIN).
  Staff can register patients, book appointments, handle follow-ups and see prescriptions. They cannot see
  earnings, expenses, other clinics, settings, backups or the recycle bin. Billing is hidden unless you tick
  "Staff can see billing". Which role opens depends on the PIN typed, so keep your own PIN private.
- **Recycle bin:** anything deleted goes to More > Recycle bin for 30 days. Restore it or delete it for good.
- **Screenshots are blocked** inside the app, and patient details are hidden in the recent-apps view.
- **Backups are password protected.** Backup asks for a password (min 6 characters) and scrambles the file.
  Restore asks for the same password. **Without the password a backup cannot be opened.**
- **Backup reminder:** the Home screen warns if the clinic has not been backed up for 7 days.
- **Android auto-backup is switched off**, so copies of the records are only made by your own Backup button.

## Permanent signing key (so updates keep your data)
- The first build creates a signing key and saves it in the `signing` folder of your repository, then every
  later build uses the same key. New APKs then install OVER the old app and keep all records.
- **Keep the repository PRIVATE and never delete the `signing` folder.** Anyone who can read the repository
  can sign apps as you. If the folder is lost, the next APK will not install over the old one.
- **One-time step:** an app installed from an older build was signed with a different key. Make a Backup,
  uninstall the old app, install this one, then Restore.

## Everyday safety
- Keep a screen lock on the phone, turn on Find My Device, and use two-step verification on Google and GitHub.
- Save backups to a private Google Drive folder, not WhatsApp groups. Never upload backups to GitHub.
- Test a Restore once so you know the backup and its password work.

## Important
- **Back up regularly** with the Backup button (share the file to Google Drive or WhatsApp).
  Uninstalling the app or clearing its data deletes the records. Restore brings them back.
- Data lives on one phone. A second phone needs its own copy (Backup > Restore).
- This build is for your own use, not a Play Store release.
