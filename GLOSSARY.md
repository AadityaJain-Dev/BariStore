# BariStore

An app store that runs in a-Shell, reads the catalogs the user adds, and signs and installs their apps on the device.

## Language

**Source**:
A catalog of apps the user added to BariStore by its address.
_Avoid_: repo, feed. (In IPA-sources a Source is who published an app; here it is the catalog itself.)

**App**:
Everything the user's **Sources** list under one key, shown as one card with one **Version** per **Source** and **Channel**.
_Avoid_: card, merged app. (In IPA-sources an App is one **Source**'s entries only; BariStore's App spans every **Source**.)

**Version**:
One build of an **App**, as one **Source** lists it on one **Channel**; what the user picks in "Choose a version".
_Avoid_: variant, entry, offer

**Channel**:
A **Source**'s beta track for an **App**; a stable **Version** has none.
_Avoid_: track, release channel
