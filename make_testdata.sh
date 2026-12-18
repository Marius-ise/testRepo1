#!/usr/bin/env bash
# Generates JS test files for XONE-12593 into the folder given as $1.
set -euo pipefail
ROOT="$1"
cd "$ROOT"

# mk <relative path> <header lines (without the hello world body)>
mk() {
  local path="$1"; shift
  mkdir -p "$(dirname "$path")"
  {
    printf '%s\n' "$@"
    printf '\n'
    printf "console.log('Hello World');\n"
  } > "$path"
}

# ---------------------------------------------------------------- 01 valid baseline
mk "01_valid/HelloWorld.js" \
  "// @templateId HelloWorld" \
  "// @templateName Hello World" \
  "// @templateName.de Hallo Welt" \
  "// @category Examples" \
  "// @category.de Beispiele" \
  "// Prints Hello World to the console."

mk "01_valid/HelloMinimal.js" \
  "// @templateId HelloMinimal" \
  "// @templateName Hello minimal" \
  "// Only @templateId and @templateName, no category."

mk "01_valid/HelloAllLanguages.js" \
  "// @templateId HelloAllLanguages" \
  "// @templateName Hello (default)" \
  "// @templateName.en Hello (en)" \
  "// @templateName.de Hallo (de)" \
  "// @templateName.fr Bonjour (fr)" \
  "// @templateName.it Ciao (it)" \
  "// @category Examples (default)" \
  "// @category.en Examples (en)" \
  "// @category.de Beispiele (de)" \
  "// @category.fr Exemples (fr)"

mk "01_valid/FullHeader.js" \
  "// @templateId FullHeader" \
  "// @templateName Full header" \
  "// @templateName.de Vollständiger Kopf" \
  "// @category Examples" \
  "// @category.de Beispiele" \
  "// @author Test Author" \
  "// @version 1.2.3" \
  "// Uses every annotation of a template: id, name, category, author, version and this description." \
  "// The description has a second line and is longer than the 100 characters of the tool tip in the library, so the tool tip ends with an ellipsis."

# ---------------------------------------------------------------- 02 templateName resolution
mk "02_templateName/N01_DefaultAndDe.js" \
  "// @templateId N01_DefaultAndDe" \
  "// @templateName N01 English default" \
  "// @templateName.de N01 Deutsch"

mk "02_templateName/N02_DefaultOnly.js" \
  "// @templateId N02_DefaultOnly" \
  "// @templateName N02 English default"

mk "02_templateName/N03_DeOnly.js" \
  "// @templateId N03_DeOnly" \
  "// @templateName.de N03 Deutsch"

mk "02_templateName/N04_EnAndDe.js" \
  "// @templateId N04_EnAndDe" \
  "// @templateName.en N04 English (en)" \
  "// @templateName.de N04 Deutsch"

mk "02_templateName/N05_DefaultAndEn.js" \
  "// @templateId N05_DefaultAndEn" \
  "// @templateName N05 English default" \
  "// @templateName.en N05 English (en) - never shown"

mk "02_templateName/N06_FrIt.js" \
  "// @templateId N06_FrIt" \
  "// @templateName.fr N06 Français" \
  "// @templateName.it N06 Italiano"

mk "02_templateName/N07_ItFr.js" \
  "// @templateId N07_ItFr" \
  "// @templateName.it N07 Italiano" \
  "// @templateName.fr N07 Français"

mk "02_templateName/N08_NoName.js" \
  "// @templateId N08_NoName" \
  "// No @templateName at all: the @templateId value is shown."

mk "02_templateName/N09_EmptyDefault.js" \
  "// @templateId N09_EmptyDefault" \
  "// @templateName" \
  "// @templateName.de N09 Deutsch"

mk "02_templateName/N10_EmptyDeWithDefault.js" \
  "// @templateId N10_EmptyDeWithDefault" \
  "// @templateName N10 English default" \
  "// @templateName.de"

mk "02_templateName/N11_DuplicateDefault.js" \
  "// @templateId N11_DuplicateDefault" \
  "// @templateName N11 first default" \
  "// @templateName N11 second default"

mk "02_templateName/N12_SuffixCaseAndRegion.js" \
  "// @templateId N12_SuffixCaseAndRegion" \
  "// @templateName.DE N12 Deutsch (.DE)" \
  "// @templateName.de-DE N12 Deutsch (.de-DE)"

mk "02_templateName/N13_UnknownSuffix.js" \
  "// @templateId N13_UnknownSuffix" \
  "// @templateName.xx N13 unknown language"

mk "02_templateName/N14_SpecialCharacters.js" \
  "// @templateId N14_SpecialCharacters" \
  "// @templateName N14 <b>Bold</b> & \"quotes\" 'single' 😀" \
  "// @templateName.de N14 Wärme & Kälte – Größe ß äöüÄÖÜ"

mk "02_templateName/N15_VeryLongName.js" \
  "// @templateId N15_VeryLongName" \
  "// @templateName N15 This is a very long template name that is meant to test how the library and tooltips behave when the name does not fit into the available space at all and keeps going on and on"

mk "02_templateName/N16_GermanTextWithoutSuffix.js" \
  "// @templateId N16_GermanTextWithoutSuffix" \
  "// @templateName N16 Deutscher Text ohne Suffix" \
  "// @templateName.en N16 English text with .en suffix" \
  "// Same mistake as SungrowControl.js: the German text is treated as English default."

# ---------------------------------------------------------------- 03 category
mk "03_category/C01_NoCategory.js" \
  "// @templateId C01_NoCategory" \
  "// @templateName C01 no category"

mk "03_category/C02_DefaultAndDe.js" \
  "// @templateId C02_DefaultAndDe" \
  "// @templateName C02 category default and de" \
  "// @category Energy" \
  "// @category.de Energie"

mk "03_category/C03_DeOnly.js" \
  "// @templateId C03_DeOnly" \
  "// @templateName C03 category de only" \
  "// @category.de Energie"

mk "03_category/C04_EnAndDeWithoutDefault.js" \
  "// @templateId C04_EnAndDeWithoutDefault" \
  "// @templateName C04 category en and de" \
  "// @category.en Energy" \
  "// @category.de Energie"

mk "03_category/C05_Nested.js" \
  "// @templateId C05_Nested" \
  "// @templateName C05 nested category" \
  "// @category Energy/Photovoltaics" \
  "// @category.de Energie/Photovoltaik"

mk "03_category/C06_SameCategoryDifferentCase.js" \
  "// @templateId C06_SameCategoryDifferentCase" \
  "// @templateName C06 category in lower case" \
  "// @category energy" \
  "// @category.de energie"

mk "03_category/C07_EmptyCategory.js" \
  "// @templateId C07_EmptyCategory" \
  "// @templateName C07 empty category" \
  "// @category"

mk "03_category/C08_TwoCategories.js" \
  "// @templateId C08_TwoCategories" \
  "// @templateName C08 two category lines" \
  "// @category Energy" \
  "// @category Heating"

mk "03_category/C09_CategoryWithoutTemplateName.js" \
  "// @templateId C09_CategoryWithoutTemplateName" \
  "// @category Examples" \
  "// @category.de Beispiele"

mk "03_category/C10_FrOnly.js" \
  "// @templateId C10_FrOnly" \
  "// @templateName C10 category fr only" \
  "// @category.fr Énergie"

mk "03_category/C11_SpecialCharacters.js" \
  "// @templateId C11_SpecialCharacters" \
  "// @templateName C11 special characters in category" \
  "// @category Heating & Cooling <HVAC>" \
  "// @category.de Wärme & Kälte"

# ---------------------------------------------------------------- 04 @templateId tag
mk "04_templateTag/T01_Missing.js" \
  "// @templateName T01 @templateId missing" \
  "// @category Examples"

mk "04_templateTag/T02_Empty.js" \
  "// @templateId" \
  "// @templateName T02 @templateId empty"

mk "04_templateTag/T03_Whitespace.js" \
  "// @templateId    " \
  "// @templateName T03 @templateId whitespace only"

mk "04_templateTag/T04_Twice.js" \
  "// @templateId T04_First" \
  "// @templateId T04_Second" \
  "// @templateName T04 @templateId twice"

mk "04_templateTag/T05_UpperCase.js" \
  "// @Template T05_UpperCase" \
  "// @templateName T05 @Template with capital T"

mk "04_templateTag/T06_NoSpaceAfterSlashes.js" \
  "//@templateId T06_NoSpaceAfterSlashes" \
  "//@templateName T06 no space after //"

mk "04_templateTag/T07_TabSeparator.js" \
  "//	@templateId	T07_TabSeparator" \
  "//	@templateName	T07 tabs instead of spaces"

mk "04_templateTag/T08_SpecialCharsInId.js" \
  "// @templateId My.Template-08_Ä ö (special)" \
  "// @templateName T08 special characters and spaces in the id"

mk "04_templateTag/T09_TrailingWhitespace.js" \
  "// @templateId T09_TrailingWhitespace   " \
  "// @templateName T09 trailing spaces after the id   "

# Block comment instead of line comments
mkdir -p 04_templateTag
cat > "04_templateTag/T10_BlockComment.js" <<'EOF'
/*
 * @templateId T10_BlockComment
 * @templateName T10 annotations in a block comment
 * @category Examples
 */

console.log('Hello World');
EOF

# Annotations after the first code line
cat > "04_templateTag/T11_NotAtTop.js" <<'EOF'
'use strict';
console.log('Hello World');

// @templateId T11_NotAtTop
// @templateName T11 annotations after code
EOF

# @templateId only inside a string, not in a comment
cat > "04_templateTag/T12_OnlyInString.js" <<'EOF'
// A helper file without a real @templateId tag.
const text = '// @templateId T12_OnlyInString';
console.log('Hello World', text);
EOF

# @templateId appears in the middle of a free-text comment line
mk "04_templateTag/T13_InFreeText.js" \
  "// This file mentions @templateId T13_InFreeText in the middle of a sentence." \
  "// @templateName T13 @templateId not at the start of the comment"

# ---------------------------------------------------------------- 05 duplicates
mk "05_duplicates/sameFileName/folderA/Hello.js" \
  "// @templateId D01_SameFileNameA" \
  "// @templateName D01 same file name (folder A)"

mk "05_duplicates/sameFileName/folderB/Hello.js" \
  "// @templateId D01_SameFileNameB" \
  "// @templateName D01 same file name (folder B)"

mk "05_duplicates/sameTemplateId/First.js" \
  "// @templateId D02_DuplicateId" \
  "// @templateName D02 duplicate id (First.js)"

mk "05_duplicates/sameTemplateId/Second.js" \
  "// @templateId D02_DuplicateId" \
  "// @templateName D02 duplicate id (Second.js)"

mk "05_duplicates/sameTemplateIdOtherFolder/deep/Third.js" \
  "// @templateId D02_DuplicateId" \
  "// @templateName D02 duplicate id (deep/Third.js)"

mk "05_duplicates/sameTemplateName/One.js" \
  "// @templateId D03_SameNameOne" \
  "// @templateName D03 same display name"

mk "05_duplicates/sameTemplateName/Two.js" \
  "// @templateId D03_SameNameTwo" \
  "// @templateName D03 same display name"

mk "05_duplicates/idDifferentCase/Lower.js" \
  "// @templateId d04_caseid" \
  "// @templateName D04 id in lower case"

mk "05_duplicates/idDifferentCase/Upper.js" \
  "// @templateId D04_CASEID" \
  "// @templateName D04 id in upper case"

mk "05_duplicates/sameIdAsValid/HelloWorldCopy.js" \
  "// @templateId HelloWorld" \
  "// @templateName Hello World (copy with the id of 01_valid/HelloWorld.js)"

mk "05_duplicates/fileNameEqualsOtherId/HelloMinimal.js" \
  "// @templateId D05_NotHelloMinimal" \
  "// @templateName D05 file name equals the id of another template"

# ---------------------------------------------------------------- 06 folder structure
mk "06_folders/level1/level2/level3/level4/level5/level6/Deep.js" \
  "// @templateId F01_Deep" \
  "// @templateName F01 six folder levels deep"

mk "06_folders/folder with spaces/Script With Spaces.js" \
  "// @templateId F02_Spaces" \
  "// @templateName F02 spaces in folder and file name"

mk "06_folders/Wärme & Kälte/Heizung_Größe.js" \
  "// @templateId F03_Umlauts" \
  "// @templateName F03 umlauts and & in the path" \
  "// @templateName.de F03 Umlaute und & im Pfad"

mk "06_folders/.hidden/Hidden.js" \
  "// @templateId F04_HiddenFolder" \
  "// @templateName F04 in a folder starting with a dot"

mk "06_folders/node_modules/some-lib/index.js" \
  "// @templateId F05_InNodeModules" \
  "// @templateName F05 template inside node_modules"

mk "06_folders/Template.Name.With.Dots.js" \
  "// @templateId F06_Dots" \
  "// @templateName F06 dots in the file name"

mk "06_folders/UPPERCASE.JS" \
  "// @templateId F07_UpperCaseExtension" \
  "// @templateName F07 file extension .JS in upper case"

# ---------------------------------------------------------------- 07 non-template files
mkdir -p 07_noTemplate
cat > "07_noTemplate/helperLibrary.js" <<'EOF'
// A helper library without any annotations.
function hello() {
  console.log('Hello World');
}
EOF

mk "07_noTemplate/OnlyTemplateName.js" \
  "// @templateName Only a name, no @templateId"

mk "07_noTemplate/OnlyCategory.js" \
  "// @category Examples"

# ---------------------------------------------------------------- 08 help files
mk "08_helpFiles/H01_MissingHelp.js" \
  "// @templateId H01_MissingHelp" \
  "// @templateName H01 no HTML help file"

mk "08_helpFiles/H02_UpperCaseHelp.js" \
  "// @templateId H02_UpperCaseHelp" \
  "// @templateName H02 HTML file name in upper case"

# ---------------------------------------------------------------- 09 ports
# A real script for the JavaScript node: the node creates its inputs, parameters and outputs from the
# @inputs/@params/@outputs annotations when the template is dropped on a logic page (XONE-12726).
mkdir -p 09_ports
cat > 09_ports/ThresholdSwitch.js <<'JS'
// @templateId ThresholdSwitch
// @templateName Threshold switch with ports
// @templateName.de Schwellwertschalter mit Ports
// @category Examples
// @category.de Beispiele
// @author Test Author
// @version 1.0.0
// Switches "above" on when "value" rises above threshold + hysteresis and off when it falls below threshold - hysteresis.
// Placed on a logic page, the node has 2 inputs, 2 parameters and 3 outputs of different types.
// @inputs 2
// @input1 value: number = 0
// @input2 enable: bool = true
// @params 2
// @param1 threshold: number = 20
// @param2 hysteresis: number = 1
// @outputs 3
// @output1 above: bool
// @output2 difference: number
// @output3 state: string
if (node.trigger !== 'input') return;
const s = node.state;
s.above ??= false;
if (!enable) {
  s.above = false;
  return { above: false, difference: value - threshold, state: 'disabled' };
}
if (!s.above && value > threshold + hysteresis) s.above = true;
else if (s.above && value < threshold - hysteresis) s.above = false;
return { above: s.above, difference: value - threshold, state: s.above ? 'above' : 'below' };
JS

# ---------------------------------------------------------------- HTML help files
# Every JS file gets an HTML file with the same base name in the same folder, except:
#   08_helpFiles/H01_MissingHelp.js   -> no HTML file
#   08_helpFiles/H02_UpperCaseHelp.js -> H02_UPPERCASEHELP.html (base name in upper case)

html_escape() { sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g'; }

write_help() {
  local js="$1" html="$2"
  local name rel
  name="$(basename "$js" | html_escape)"
  rel="$(printf '%s' "${js#./}" | html_escape)"
  {
    printf '<!DOCTYPE html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
    printf '<title>%s</title>\n</head>\n<body>\n' "$name"
    printf '<h1>%s</h1>\n' "$name"
    printf '<p>Test help file for <code>%s</code>. The script only writes "Hello World" to the console; the file tests the annotations below.</p>\n' "$rel"
    printf '<h2>Annotations</h2>\n<pre>\n'
    { grep -E '^[[:space:]]*(//|/\*|\*)' "$js" || true; } | html_escape
    printf '</pre>\n</body>\n</html>\n'
  } > "$html"
}

find . -type f -iname '*.js' -print0 | while IFS= read -r -d '' js; do
  case "$js" in
    ./08_helpFiles/H01_MissingHelp.js) continue ;;
  esac
  dir="$(dirname "$js")"
  base="$(basename "$js")"
  base="${base%.*}"
  if [ "$js" = "./08_helpFiles/H02_UpperCaseHelp.js" ]; then
    base="${base^^}"
  fi
  write_help "$js" "$dir/$base.html"
done

echo "done"
