# jsTestData – JS template test files (XONE-12593)

Every file has the same script body (`console.log('Hello World');`); only the annotations differ.
Every JS file has an HTML help file with the same base name in the same folder (title = JS file name, body = the file's annotations), except the two cases in `08_helpFiles`.
For XONE-12593 every file must be synchronized 1:1. The expected display values below are for the later display logic.

**Name rule:** `@templateName.<GPA language>` → `@templateName` (default, English) → `@templateName.en` → first `@templateName.*` in the file → value of `@templateId`.
**Category rule:** not decided yet. The expectations below assume the same order as for the name. **(?)** = open question.

## 01_valid – baseline

| File | GPA German | GPA English |
|---|---|---|
| HelloWorld.js | Hallo Welt / Beispiele | Hello World / Examples |
| HelloMinimal.js | Hello minimal / no category | Hello minimal / no category |
| HelloAllLanguages.js | Hallo (de) / Beispiele (de) | Hello (default) / Examples (default) |
| FullHeader.js | Vollständiger Kopf / Beispiele | Full header / Examples |

`FullHeader.js` uses every annotation (`@author Test Author`, `@version 1.2.3`, a description of two lines): the info shows author, version, the whole description and the help link; the tool tip is shortened to 100 characters with "…".

## 02_templateName – name resolution

| File | GPA German | GPA English |
|---|---|---|
| N01_DefaultAndDe | N01 Deutsch | N01 English default |
| N02_DefaultOnly | N02 English default | N02 English default |
| N03_DeOnly | N03 Deutsch | N03 Deutsch (first found) |
| N04_EnAndDe | N04 Deutsch | N04 English (en) |
| N05_DefaultAndEn | N05 English default | N05 English default (`.en` is never shown) |
| N06_FrIt | N06 Français | N06 Français |
| N07_ItFr | N07 Italiano | N07 Italiano (order in the file) |
| N08_NoName | N08_NoName (`@templateId`) | N08_NoName (`@templateId`) |
| N09_EmptyDefault | N09 Deutsch | (?) empty default → next step → N09 Deutsch |
| N10_EmptyDeWithDefault | (?) N10 English default | N10 English default |
| N11_DuplicateDefault | (?) first or second | (?) first or second |
| N12_SuffixCaseAndRegion | (?) does `.DE` / `.de-DE` match German? | (?) first found |
| N13_UnknownSuffix | N13 unknown language | N13 unknown language |
| N14_SpecialCharacters | Umlauts, `–`, `ß` | HTML characters and emoji are shown as text, not interpreted |
| N15_VeryLongName | – | long name in library and tooltip |
| N16_GermanTextWithoutSuffix | N16 Deutscher Text ohne Suffix | N16 Deutscher Text ohne Suffix (same mistake as SungrowControl.js) |

## 03_category

| File | GPA German | GPA English |
|---|---|---|
| C01_NoCategory | (?) no category / "Other" | (?) |
| C02_DefaultAndDe | Energie | Energy |
| C03_DeOnly | Energie | Energie (first found) |
| C04_EnAndDeWithoutDefault | Energie | Energy |
| C05_Nested | (?) Energie/Photovoltaik as one level or two levels | (?) |
| C06_SameCategoryDifferentCase | (?) merged with "Energie" from C02 or separate | (?) |
| C07_EmptyCategory | (?) like C01 | (?) |
| C08_TwoCategories | (?) first, last or both | (?) |
| C09_CategoryWithoutTemplateName | name C09_CategoryWithoutTemplateName / Beispiele | name C09_… / Examples |
| C10_FrOnly | Énergie | Énergie |
| C11_SpecialCharacters | Wärme & Kälte | `Heating & Cooling <HVAC>` as text |

## 04_templateTag

| File | Case | Expected |
|---|---|---|
| T01_Missing | no `@templateId` | not a template (logged, skipped) |
| T02_Empty | `// @templateId` | not a template |
| T03_Whitespace | `@templateId` followed by spaces only | not a template |
| T04_Twice | two `@templateId` lines | (?) first, last or invalid |
| T05_UpperCase | `@Template` | (?) case-sensitive tag? |
| T06_NoSpaceAfterSlashes | `//@templateId` | (?) |
| T07_TabSeparator | tabs instead of spaces | (?) |
| T08_SpecialCharsInId | spaces, dots, umlauts, brackets in the id | (?) allowed characters in the id |
| T09_TrailingWhitespace | spaces after the id | id is trimmed: `T09_TrailingWhitespace` |
| T10_BlockComment | annotations in `/* */` | (?) |
| T11_NotAtTop | annotations after code | (?) header only, or anywhere in the file |
| T12_OnlyInString | `@templateId` only inside a string | not a template |
| T13_InFreeText | `@templateId` in the middle of a sentence | not a template; `@templateName` is ignored as well |

## 05_duplicates

| Folder | Case | Expected |
|---|---|---|
| sameFileName | `folderA/Hello.js` and `folderB/Hello.js`, different ids | two templates |
| sameTemplateId | `First.js` and `Second.js` with id `D02_DuplicateId` | (?) |
| sameTemplateIdOtherFolder | a third file with id `D02_DuplicateId` in another folder | (?) |
| sameTemplateName | different ids, same display name | two templates with the same name |
| idDifferentCase | `d04_caseid` and `D04_CASEID` | (?) is the id case-sensitive? |
| sameIdAsValid | id `HelloWorld` again (as in 01_valid) | (?) |
| fileNameEqualsOtherId | file `HelloMinimal.js` with id `D05_NotHelloMinimal` | separate template; the file name does not matter |

Also useful: put this folder into a second repository too, so every id exists in two repositories.

## 06_folders

| File | Case |
|---|---|
| level1/…/level6/Deep.js | six folder levels |
| folder with spaces/Script With Spaces.js | spaces in folder and file name |
| Wärme & Kälte/Heizung_Größe.js | umlauts, `ß` and `&` in the path |
| .hidden/Hidden.js | folder starting with a dot (no folders are excluded, so it is found) |
| node_modules/some-lib/index.js | template inside `node_modules` (found, no exclusions) |
| Template.Name.With.Dots.js | dots in the file name |
| UPPERCASE.JS | extension in upper case: (?) is `.JS` a JS file? |

## 07_noTemplate – files that are not templates

| File | Expected |
|---|---|
| helperLibrary.js | not a template |
| OnlyTemplateName.js | not a template (no `@templateId`) |
| OnlyCategory.js | not a template |

## 08_helpFiles – HTML help

**Rule:** the HTML file is in the same folder with the same base name, compared case-insensitively.

| File | HTML file | Expected |
|---|---|---|
| H01_MissingHelp.js | none | template is shown without help |
| H02_UpperCaseHelp.js | H02_UPPERCASEHELP.html | help is found (case-insensitive) |
| 06_folders/UPPERCASE.JS | UPPERCASE.html | help is found (extension `.JS` vs `.html`) |
| 05_duplicates/sameFileName/folderA + folderB | one `Hello.html` in each folder | each `Hello.js` gets the help from its own folder |

## 09_ports – ports of the JavaScript node

| File | GPA German | GPA English |
|---|---|---|
| ThresholdSwitch.js | Schwellwertschalter mit Ports / Beispiele | Threshold switch with ports / Examples |

Unlike the other files, `ThresholdSwitch.js` is a real script with `@inputs`, `@params` and `@outputs` (XONE-12726). Dropped on a logic page, the JavaScript node is named like the template and has:

- inputs `value` (number, 0) and `enable` (bool, true)
- parameters `threshold` (number, 20) and `hysteresis` (number, 1)
- outputs `above` (bool), `difference` (number) and `state` (string)

The port annotations are not part of the description in the library. Check also that the node keeps its ports after saving and loading the project, and that undo removes the node.
