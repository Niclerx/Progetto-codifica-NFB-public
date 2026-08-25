Progetto di esame per Codifica di Testi, Informatica Umanistica a.a. 2025/2026.
Realizzato da Niccolò Filippeschi Barzan, studente Laurea Triennale in InfoUma (UniPi).

Il file .xml TEI è stato validato attraverso comando Java, richiamando il programma 'dom.Counter' di Xerces con opzione -v. Esempio del comando:
'java -cp ".\Xerces-J-bin.2.12.2\xerces-2_12_2\\*" dom.Counter -v fileName.xml'

Il file .xml TEI è stato trasformato in .html tramite l'uso del comando 'Transform' di Saxon. Esempio del comando:
'java -cp ".\SaxonHE12-9J\\*" net.sf.saxon.Transform -s:SourceFile.xml -xsl:stylesheet.xsl -o:OutputFile.html'
