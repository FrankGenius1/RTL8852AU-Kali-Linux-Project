# RTL8852AU Kali Linux Project

**Onafhankelijk hardwareonderzoek en technische documentatie**

Deze repository documenteert een onderzoek naar de TP-Link Archer TX20U Plus New USB-Wi-Fi-adapter (Realtek RTL8852AU, USB-ID `2357:013f`) op Kali Linux.

De driverbroncode en kernelcompatibiliteitswijzigingen zijn afkomstig uit en bevatten bijdragen van het oorspronkelijke project [WimLee115/rtl8852au-build](https://github.com/WimLee115/rtl8852au-build). Deze repository maakt onderscheid tussen dat upstream-werk en de hardwarewaarnemingen die voor dit project zijn vastgelegd.

## Projectresultaten

In de vastgelegde omgeving Kali Linux Rolling 2026.3 / kernel `7.2.15+kali-amd64`:

- De adapter werd herkend en de module `8852au` werd geladen.
- Er werden twee draadloze interfacenamen waargenomen: `wlan0` en `wlan1`.
- NetworkManager herkende beide interfaces.
- Een scan op `wlan1` leverde resultaten op.

**Belangrijke beperking:** Het zien van twee interfacenamen bewijst op zichzelf geen volledige gelijktijdige werking. De beschikbare documentatie bevestigt nog niet definitief gelijktijdig VIF-gebruik, stabiele monitor-mode of packet injection. Zie [Observaties van twee interfaces](DUAL-INTERFACE-OBSERVATIONS.md) en het [Technisch eindrapport](FINAL-TECHNICAL-REPORT.md).

## Broncode-archief

De repository bevat [`rtl8852au-source-bundle.zip`](rtl8852au-source-bundle.zip) (ongeveer 11,25 MB). Gebruik in GitHub de optie **Download raw file** om het archief op te halen.

**Verificatie van het archief moet nog plaatsvinden.** De interne bestandsstructuur, de exacte relatie met de broncode die bij de vastgelegde tests is gebruikt, en een schone extractie/build zijn nog niet gecontroleerd. Het archief mag daarom nog niet worden beschouwd als een bevestigde reproduceerbare release. Het is niet als asset toegevoegd aan GitHub Release [v0.1.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.1.0); die release is een documentatiemijlpaal.

## Documentatie

- [Projectscope en herkomst van de broncode](PROJECT-SCOPE.md)
- [Projectstatus](PROJECT-STATUS.md)
- [Observaties van twee interfaces](DUAL-INTERFACE-OBSERVATIONS.md)
- [Technisch eindrapport](FINAL-TECHNICAL-REPORT.md)
- [Notities over Linux 7.2-compatibiliteit](LINUX-7.2-COMPATIBILITY.md)
- [Repository-inhoud en verificatieplan voor het archief](REPOSITORY-CONTENTS.md)

## Naamsvermelding en projectomvang

Dit is een onafhankelijk projectverslag, geen officiële release van Realtek, TP-Link, Kali Linux of de beheerder van de upstream-repository. Broncode, licenties en vermeldingen van upstream-bijdragen moeten behouden blijven wanneer het broncode-archief wordt gecontroleerd of verspreid.

Het project rapporteert uitsluitend tests en waarnemingen die hier zijn gedocumenteerd. Configuratieopties en upstream-beschrijvingen van functies vervangen geen praktische validatie op de genoemde adapter en kernel.
