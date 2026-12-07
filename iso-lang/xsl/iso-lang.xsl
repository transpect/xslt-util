<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tr="http://transpect.io"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <!--  function tr:is-valid-iso-lang-code
          checks whether string matches ISO 639-1 language code
    -->
    
  <xsl:function name="tr:is-valid-iso-lang-code" as="xs:boolean">
    <xsl:param name="lang" as="xs:string"/>
    <xsl:sequence select="some $i in document('')//tr:langs/tr:lang satisfies $i/@code eq $lang"/>
  </xsl:function>
  
  <xsl:function name="tr:lang-is-ltr" as="xs:boolean">
    <xsl:param name="lang" as="xs:string"/>
    <xsl:sequence select="$lang = document('')//tr:langs/tr:lang[@dir eq 'ltr']/@code"/>
  </xsl:function>
  
  <xsl:function name="tr:lang-is-rtl" as="xs:boolean">
    <xsl:param name="lang" as="xs:string"/>
    <xsl:sequence select="$lang = document('')//tr:langs/tr:lang[@dir eq 'rtl']/@code"/>
  </xsl:function>
  
  <xsl:function name="tr:lang-dir" as="xs:string">
    <xsl:param name="lang" as="xs:string"/>
    <xsl:sequence select="document('')//tr:langs/tr:lang[$lang eq @code]/@dir"/>
  </xsl:function>
  
  <xsl:function name="tr:iso639-2-lang-to-iso639-1-lang" as="xs:string?">
    <xsl:param name="lang" as="xs:string"/>
    <xsl:sequence select="document('')//tr:langs/tr:lang[$lang = tokenize(@alt, '\s')]/@code"/>
  </xsl:function>
  
  <xsl:function name="tr:iso639-1-lang-to-iso639-2-lang" as="xs:string*">
    <xsl:param name="lang" as="xs:string"/>
    <xsl:sequence select="tokenize(document('')//tr:langs/tr:lang[$lang = @code]/@alt, '\s')"/>
  </xsl:function>
  
  <xsl:function name="tr:iso639-1-lang-to-hr-langname" as="xs:string*">
    <xsl:param name="code" as="xs:string"/>
    <xsl:param name="lang" as="xs:string"/>
    <xsl:variable name="name" select="concat('value-', $lang)"/>
    <xsl:sequence select="document('')//tr:langs/tr:lang[$code = @code]/@*[name() = $name]"/>
  </xsl:function>
  
  <xsl:function name="tr:iso639-1-lang-to-hr-langname" as="xs:string*">
    <xsl:param name="code" as="xs:string"/>
    <xsl:sequence select="document('')//tr:langs/tr:lang[$code = @code]/@value"/>
  </xsl:function>
  
  <xsl:function name="tr:hr-langname-to-iso639-1" as="xs:string*">
    <xsl:param name="lang" as="xs:string"/>
    <xsl:sequence select="document('')//tr:langs/tr:lang[matches(@value, $lang,'i')]/@code"/>
  </xsl:function>
  
  <tr:langs>
    <tr:lang code="ab" dir="ltr" alt="abk" value="Abkhazian" value-de="Abchasisch"/>
    <tr:lang code="aa" dir="ltr" alt="aar" value="Afar" value-de="Afar"/>
    <tr:lang code="af" dir="ltr" alt="afr" value="Afrikaans" value-de="Afrikaans"/>
    <tr:lang code="ak" dir="ltr" alt="aka" value="Akan" value-de="Akan"/>
    <tr:lang code="sq" dir="ltr" alt="sqi alb" value="Albanian" value-de="Albanisch"/>
    <tr:lang code="am" dir="ltr" alt="amh" value="Amharic" value-de="Amharisch"/>
    <tr:lang code="ar" dir="rtl" alt="ara" value="Arabic" value-de="Arabisch"/>
    <tr:lang code="an" dir="ltr" alt="arg" value="Aragonese" value-de="Aragonesisch"/>
    <tr:lang code="hy" dir="ltr" alt="hye arm" value="Armenian" value-de="Armenisch"/>
    <tr:lang code="as" dir="ltr" alt="asm" value="Assamese" value-de="Assamesisch"/>
    <tr:lang code="av" dir="ltr" alt="ava" value="Avaric" value-de="Awarisch"/>
    <tr:lang code="ae" dir="ltr" alt="ave" value="Avestan" value-de="Avestisch"/>
    <tr:lang code="ay" dir="ltr" alt="aym" value="Aymara" value-de="Aymara"/>
    <tr:lang code="az" dir="ltr" alt="aze" value="Azerbaijani" value-de="Aserbaidschanisch"/>
    <tr:lang code="bm" dir="ltr" alt="bam" value="Bambara" value-de="Bambara"/>
    <tr:lang code="ba" dir="ltr" alt="bak" value="Bashkir" value-de="Baschkirisch"/>
    <tr:lang code="eu" dir="ltr" alt="eus baq" value="Basque" value-de="Baskisch"/>
    <tr:lang code="be" dir="ltr" alt="bel" value="Belarusian" value-de="Belarussisch"/>
    <tr:lang code="bn" dir="ltr" alt="ben" value="Bengali" value-de="Bengalisch"/>
    <tr:lang code="bi" dir="ltr" alt="bis" value="Bislama" value-de="Bislama"/>
    <tr:lang code="bs" dir="ltr" alt="bos" value="Bosnian" value-de="Bosnisch"/>
    <tr:lang code="br" dir="ltr" alt="bre" value="Breton" value-de="Bretonisch"/>
    <tr:lang code="bg" dir="ltr" alt="bul" value="Bulgarian" value-de="Bulgarisch"/>
    <tr:lang code="my" dir="ltr" alt="mya bur" value="Burmese" value-de="Birmanisch"/>
    <tr:lang code="ca" dir="ltr" alt="cat" value="Catalan; Valencian" value-de="Katalanisch; Valencianisch"/>
    <tr:lang code="ch" dir="ltr" alt="cha" value="Chamorro" value-de="Chamorro"/>
    <tr:lang code="ce" dir="ltr" alt="che" value="Chechen" value-de="Tschetschenisch"/>
    <tr:lang code="ny" dir="ltr" alt="nya" value="Chichewa; Chewa; Nyanja" value-de="Chichewa; Chewa; Nyanja"/>
    <tr:lang code="zh" dir="ltr" alt="zho chi" value="Chinese" value-de="Chinesisch"/>
    <tr:lang code="cu" dir="ltr" alt="chu" value="Church Slavonic; Old Slavonic; Old Church Slavonic" value-de="Kirchenslawisch; Altslawisch; Altkirchenslawisch"/>
    <tr:lang code="cv" dir="ltr" alt="chv" value="Chuvash" value-de="Tschuwaschisch"/>
    <tr:lang code="kw" dir="ltr" alt="cor" value="Cornish" value-de="Kornisch"/>
    <tr:lang code="co" dir="ltr" alt="cos" value="Corsican" value-de="Korsisch"/>
    <tr:lang code="cr" dir="ltr" alt="cre" value="Cree" value-de="Cree"/>
    <tr:lang code="hr" dir="ltr" alt="hrv" value="Croatian" value-de="Kroatisch"/>
    <tr:lang code="cs" dir="ltr" alt="ces cze" value="Czech" value-de="Tschechisch"/>
    <tr:lang code="da" dir="ltr" alt="dan" value="Danish" value-de="Dänisch"/>
    <tr:lang code="dv" dir="rtl" alt="div" value="Divehi; Dhivehi; Maldivian" value-de="Divehi; Dhivehi; Maledivisch"/>
    <tr:lang code="nl" dir="ltr" alt="nld dut" value="Dutch; Flemish" value-de="Niederländisch; Flämisch"/>
    <tr:lang code="dz" dir="ltr" alt="dzo" value="Dzongkha" value-de="Dzongkha"/>
    <tr:lang code="en" dir="ltr" alt="eng" value="English" value-de="Englisch"/>
    <tr:lang code="eo" dir="ltr" alt="epo" value="Esperanto" value-de="Esperanto"/>
    <tr:lang code="et" dir="ltr" alt="est" value="Estonian" value-de="Estnisch"/>
    <tr:lang code="ee" dir="ltr" alt="ewe" value="Ewe" value-de="Ewe"/>
    <tr:lang code="fo" dir="ltr" alt="fao" value="Faroese" value-de="Färöisch"/>
    <tr:lang code="fj" dir="ltr" alt="fij" value="Fijian" value-de="Fidschianisch"/>
    <tr:lang code="fi" dir="ltr" alt="fin" value="Finnish" value-de="Finnisch"/>
    <tr:lang code="fr" dir="ltr" alt="fra fre" value="French" value-de="Französisch"/>
    <tr:lang code="fy" dir="ltr" alt="fry" value="Western Frisian" value-de="Westfriesisch"/>
    <tr:lang code="ff" dir="ltr" alt="ful" value="Fulah" value-de="Fulfulde"/>
    <tr:lang code="gd" dir="ltr" alt="gla" value="Gaelic; Scottish Gaelic" value-de="Gälisch; Schottisch-Gälisch"/>
    <tr:lang code="gl" dir="ltr" alt="glg" value="Galician" value-de="Galicisch"/>
    <tr:lang code="lg" dir="ltr" alt="lug" value="Ganda" value-de="Luganda"/>
    <tr:lang code="ka" dir="ltr" alt="kat geo" value="Georgian" value-de="Georgisch"/>
    <tr:lang code="de" dir="ltr" alt="deu ger" value="German" value-de="Deutsch"/>
    <tr:lang code="el" dir="ltr" alt="ell gre" value="Greek; Modern (1453–)" value-de="Griechisch; Neugriechisch (1453–)"/>
    <tr:lang code="kl" dir="ltr" alt="kal" value="Kalaallisut; Greenlandic" value-de="Kalaallisut; Grönländisch"/>
    <tr:lang code="gn" dir="ltr" alt="grn" value="Guarani" value-de="Guaraní"/>
    <tr:lang code="gu" dir="ltr" alt="guj" value="Gujarati" value-de="Gujarati"/>
    <tr:lang code="ht" dir="ltr" alt="hat" value="Haitian; Haitian Creole" value-de="Haitianisch; Haitianisches Kreolisch"/>
    <tr:lang code="ha" dir="rtl" alt="hau" value="Hausa" value-de="Hausa"/>
    <tr:lang code="he" dir="rtl" alt="heb" value="Hebrew" value-de="Hebräisch"/>
    <tr:lang code="hz" dir="ltr" alt="her" value="Herero" value-de="Herero"/>
    <tr:lang code="hi" dir="ltr" alt="hin" value="Hindi" value-de="Hindi"/>
    <tr:lang code="ho" dir="ltr" alt="hmo" value="Hiri Motu" value-de="Hiri Motu"/>
    <tr:lang code="hu" dir="ltr" alt="hun" value="Hungarian" value-de="Ungarisch"/>
    <tr:lang code="is" dir="ltr" alt="isl ice" value="Icelandic" value-de="Isländisch"/>
    <tr:lang code="io" dir="ltr" alt="ido" value="Ido" value-de="Ido"/>
    <tr:lang code="ig" dir="ltr" alt="ibo" value="Igbo" value-de="Igbo"/>
    <tr:lang code="id" dir="ltr" alt="ind" value="Indonesian" value-de="Indonesisch"/>
    <tr:lang code="ia" dir="ltr" alt="ina" value="Interlingua (International Auxiliary Language Association)" value-de="Interlingua (International Auxiliary Language Association)"/>
    <tr:lang code="ie" dir="ltr" alt="ile" value="Interlingue; Occidental" value-de="Interlingue; Occidental"/>
    <tr:lang code="iu" dir="ltr" alt="iku" value="Inuktitut" value-de="Inuktitut"/>
    <tr:lang code="ik" dir="ltr" alt="ipk" value="Inupiaq" value-de="Inupiaq"/>
    <tr:lang code="ga" dir="ltr" alt="gle" value="Irish" value-de="Irisch"/>
    <tr:lang code="it" dir="ltr" alt="ita" value="Italian" value-de="Italienisch"/>
    <tr:lang code="ja" dir="ltr" alt="jpn" value="Japanese" value-de="Japanisch"/>
    <tr:lang code="jv" dir="ltr" alt="jav" value="Javanese" value-de="Javanisch"/>
    <tr:lang code="kn" dir="ltr" alt="kan" value="Kannada" value-de="Kannada"/>
    <tr:lang code="kr" dir="ltr" alt="kau" value="Kanuri" value-de="Kanuri"/>
    <tr:lang code="ks" dir="rtl" alt="kas" value="Kashmiri" value-de="Kaschmiri"/>
    <tr:lang code="kk" dir="ltr" alt="kaz" value="Kazakh" value-de="Kasachisch"/>
    <tr:lang code="km" dir="ltr" alt="khm" value="Central Khmer" value-de="Khmer"/>
    <tr:lang code="ki" dir="ltr" alt="kik" value="Kikuyu; Gikuyu" value-de="Kikuyu; Gikuyu"/>
    <tr:lang code="rw" dir="ltr" alt="kin" value="Kinyarwanda" value-de="Kinyarwanda"/>
    <tr:lang code="ky" dir="ltr" alt="kir" value="Kirghiz; Kyrgyz" value-de="Kirgisisch"/>
    <tr:lang code="kv" dir="ltr" alt="kom" value="Komi" value-de="Komi"/>
    <tr:lang code="kg" dir="ltr" alt="kon" value="Kongo" value-de="Kikongo"/>
    <tr:lang code="ko" dir="ltr" alt="kor" value="Korean" value-de="Koreanisch"/>
    <tr:lang code="kj" dir="ltr" alt="kua" value="Kuanyama; Kwanyama" value-de="Kuanyama; Kwanyama"/>
    <tr:lang code="ku" dir="rtl" alt="kur" value="Kurdish" value-de="Kurdisch"/>
    <tr:lang code="lo" dir="ltr" alt="lao" value="Lao" value-de="Laotisch"/>
    <tr:lang code="la" dir="ltr" alt="lat" value="Latin" value-de="Latein"/>
    <tr:lang code="lv" dir="ltr" alt="lav" value="Latvian" value-de="Lettisch"/>
    <tr:lang code="li" dir="ltr" alt="lim" value="Limburgan; Limburger; Limburgish" value-de="Limburgisch"/>
    <tr:lang code="ln" dir="ltr" alt="lin" value="Lingala" value-de="Lingala"/>
    <tr:lang code="lt" dir="ltr" alt="lit" value="Lithuanian" value-de="Litauisch"/>
    <tr:lang code="lu" dir="ltr" alt="lub" value="Luba-Katanga" value-de="Luba-Katanga"/>
    <tr:lang code="lb" dir="ltr" alt="ltz" value="Luxembourgish; Letzeburgesch" value-de="Luxemburgisch"/>
    <tr:lang code="mk" dir="ltr" alt="mkd mac" value="Macedonian" value-de="Mazedonisch"/>
    <tr:lang code="mg" dir="ltr" alt="mlg" value="Malagasy" value-de="Malagasy; Madagassisch"/>
    <tr:lang code="ms" dir="ltr" alt="msa may" value="Malay" value-de="Malaiisch"/>
    <tr:lang code="ml" dir="ltr" alt="mal" value="Malayalam" value-de="Malayalam"/>
    <tr:lang code="mt" dir="ltr" alt="mlt" value="Maltese" value-de="Maltesisch"/>
    <tr:lang code="gv" dir="ltr" alt="glv" value="Manx" value-de="Manx"/>
    <tr:lang code="mi" dir="ltr" alt="mri mao" value="Maori" value-de="Maori"/>
    <tr:lang code="mr" dir="ltr" alt="mar" value="Marathi" value-de="Marathi"/>
    <tr:lang code="mh" dir="ltr" alt="mah" value="Marshallese" value-de="Marshallesisch"/>
    <tr:lang code="mn" dir="ltr" alt="mon" value="Mongolian" value-de="Mongolisch"/>
    <tr:lang code="na" dir="ltr" alt="nau" value="Nauru" value-de="Nauruisch"/>
    <tr:lang code="nv" dir="ltr" alt="nav" value="Navajo; Navaho" value-de="Navajo"/>
    <tr:lang code="nd" dir="ltr" alt="nde" value="North Ndebele" value-de="Nord-Ndebele"/>
    <tr:lang code="nr" dir="ltr" alt="nbl" value="South Ndebele" value-de="Süd-Ndebele"/>
    <tr:lang code="ng" dir="ltr" alt="ndo" value="Ndonga" value-de="Ndonga"/>
    <tr:lang code="ne" dir="ltr" alt="nep" value="Nepali" value-de="Nepali"/>
    <tr:lang code="no" dir="ltr" alt="nor" value="Norwegian" value-de="Norwegisch"/>
    <tr:lang code="nb" dir="ltr" alt="nob" value="Norwegian Bokmål" value-de="Norwegisch (Bokmål)"/>
    <tr:lang code="nn" dir="ltr" alt="nno" value="Norwegian Nynorsk" value-de="Norwegisch (Nynorsk)"/>
    <tr:lang code="ii" dir="ltr" alt="iii" value="Sichuan Yi; Nuosu" value-de="Sichuan-Yi; Nuosu"/>
    <tr:lang code="oc" dir="ltr" alt="oci" value="Occitan" value-de="Okzitanisch"/>
    <tr:lang code="oj" dir="ltr" alt="oji" value="Ojibwa" value-de="Ojibwe"/>
    <tr:lang code="or" dir="ltr" alt="ori" value="Oriya" value-de="Oriya"/>
    <tr:lang code="om" dir="ltr" alt="orm" value="Oromo" value-de="Oromo"/>
    <tr:lang code="os" dir="ltr" alt="oss" value="Ossetian; Ossetic" value-de="Ossetisch"/>
    <tr:lang code="pi" dir="ltr" alt="pli" value="Pali" value-de="Pali"/>
    <tr:lang code="ps" dir="rtl" alt="pus" value="Pashto; Pushto" value-de="Paschtu"/>
    <tr:lang code="fa" dir="rtl" alt="fas per" value="Persian" value-de="Persisch"/>
    <tr:lang code="pl" dir="ltr" alt="pol" value="Polish" value-de="Polnisch"/>
    <tr:lang code="pt" dir="ltr" alt="por" value="Portuguese" value-de="Portugiesisch"/>
    <tr:lang code="pa" dir="ltr" alt="pan" value="Punjabi; Panjabi" value-de="Panjabi"/>
    <tr:lang code="qu" dir="ltr" alt="que" value="Quechua" value-de="Quechua"/>
    <tr:lang code="ro" dir="ltr" alt="ron rum" value="Romanian; Moldavian; Moldovan" value-de="Rumänisch; Moldauisch"/>
    <tr:lang code="rm" dir="ltr" alt="roh" value="Romansh" value-de="Rätoromanisch"/>
    <tr:lang code="rn" dir="ltr" alt="run" value="Rundi" value-de="Kirundi"/>
    <tr:lang code="ru" dir="ltr" alt="rus" value="Russian" value-de="Russisch"/>
    <tr:lang code="se" dir="ltr" alt="sme" value="Northern Sami" value-de="Nordsamisch"/>
    <tr:lang code="sm" dir="ltr" alt="smo" value="Samoan" value-de="Samoanisch"/>
    <tr:lang code="sg" dir="ltr" alt="sag" value="Sango" value-de="Sango"/>
    <tr:lang code="sa" dir="ltr" alt="san" value="Sanskrit" value-de="Sanskrit"/>
    <tr:lang code="sc" dir="ltr" alt="srd" value="Sardinian" value-de="Sardisch"/>
    <tr:lang code="sr" dir="ltr" alt="srp" value="Serbian" value-de="Serbisch"/>
    <tr:lang code="sn" dir="ltr" alt="sna" value="Shona" value-de="Shona"/>
    <tr:lang code="sd" dir="ltr" alt="snd" value="Sindhi" value-de="Sindhi"/>
    <tr:lang code="si" dir="ltr" alt="sin" value="Sinhala; Sinhalese" value-de="Singhalesisch"/>
    <tr:lang code="sk" dir="ltr" alt="slk slo" value="Slovak" value-de="Slowakisch"/>
    <tr:lang code="sl" dir="ltr" alt="slv" value="Slovenian" value-de="Slowenisch"/>
    <tr:lang code="so" dir="ltr" alt="som" value="Somali" value-de="Somali"/>
    <tr:lang code="st" dir="ltr" alt="sot" value="Southern Sotho" value-de="Sesotho; Süd-Sotho"/>
    <tr:lang code="es" dir="ltr" alt="spa" value="Spanish; Castilian" value-de="Spanisch; Kastilisch"/>
    <tr:lang code="su" dir="ltr" alt="sun" value="Sundanese" value-de="Sundanesisch"/>
    <tr:lang code="sw" dir="ltr" alt="swa" value="Swahili" value-de="Swahili"/>
    <tr:lang code="ss" dir="ltr" alt="ssw" value="Swati" value-de="Siswati"/>
    <tr:lang code="sv" dir="ltr" alt="swe" value="Swedish" value-de="Schwedisch"/>
    <tr:lang code="tl" dir="ltr" alt="tgl" value="Tagalog" value-de="Tagalog"/>
    <tr:lang code="ty" dir="ltr" alt="tah" value="Tahitian" value-de="Tahitianisch"/>
    <tr:lang code="tg" dir="ltr" alt="tgk" value="Tajik" value-de="Tadschikisch"/>
    <tr:lang code="ta" dir="ltr" alt="tam" value="Tamil" value-de="Tamil"/>
    <tr:lang code="tt" dir="ltr" alt="tat" value="Tatar" value-de="Tatarisch"/>
    <tr:lang code="te" dir="ltr" alt="tel" value="Telugu" value-de="Telugu"/>
    <tr:lang code="th" dir="ltr" alt="tha" value="Thai" value-de="Thailändisch"/>
    <tr:lang code="bo" dir="ltr" alt="bod tib" value="Tibetan" value-de="Tibetisch"/>
    <tr:lang code="ti" dir="ltr" alt="tir" value="Tigrinya" value-de="Tigrinya"/>
    <tr:lang code="to" dir="ltr" alt="ton" value="Tonga (Tonga Islands)" value-de="Tongaisch"/>
    <tr:lang code="ts" dir="ltr" alt="tso" value="Tsonga" value-de="Xitsonga"/>
    <tr:lang code="tn" dir="ltr" alt="tsn" value="Tswana" value-de="Setswana"/>
    <tr:lang code="tr" dir="ltr" alt="tur" value="Turkish" value-de="Türkisch"/>
    <tr:lang code="tk" dir="ltr" alt="tuk" value="Turkmen" value-de="Turkmenisch"/>
    <tr:lang code="tw" dir="ltr" alt="twi" value="Twi" value-de="Twi"/>
    <tr:lang code="ug" dir="ltr" alt="uig" value="Uighur; Uyghur" value-de="Uigurisch"/>
    <tr:lang code="uk" dir="ltr" alt="ukr" value="Ukrainian" value-de="Ukrainisch"/>
    <tr:lang code="ur" dir="rtl" alt="urd" value="Urdu" value-de="Urdu"/>
    <tr:lang code="uz" dir="ltr" alt="uzb" value="Uzbek" value-de="Usbekisch"/>
    <tr:lang code="ve" dir="ltr" alt="ven" value="Venda" value-de="Venda"/>
    <tr:lang code="vi" dir="ltr" alt="vie" value="Vietnamese" value-de="Vietnamesisch"/>
    <tr:lang code="vo" dir="ltr" alt="vol" value="Volapük" value-de="Volapük"/>
    <tr:lang code="wa" dir="ltr" alt="wln" value="Walloon" value-de="Wallonisch"/>
    <tr:lang code="cy" dir="ltr" alt="cym wel" value="Welsh" value-de="Walisisch"/>
    <tr:lang code="wo" dir="ltr" alt="wol" value="Wolof" value-de="Wolof"/>
    <tr:lang code="xh" dir="ltr" alt="xho" value="Xhosa" value-de="Xhosa"/>
    <tr:lang code="yi" dir="rtl" alt="yid" value="Yiddish" value-de="Jiddisch"/>
    <tr:lang code="yo" dir="ltr" alt="yor" value="Yoruba" value-de="Yoruba"/>
    <tr:lang code="za" dir="ltr" alt="zha" value="Zhuang; Chuang" value-de="Zhuang"/>
    <tr:lang code="zu" dir="ltr" alt="zul" value="Zulu" value-de="Zulu"/>
  </tr:langs>
  
</xsl:stylesheet>