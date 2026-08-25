<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="3.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0">


    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <link rel="stylesheet" href="CSSTeiNFB.css"/>
                <script src="JSTeiNFB.js"/>
                <link rel="preconnect" href="https://fonts.googleapis.com"/>
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
                <link href="https://fonts.googleapis.com/css2?family=Noto+Sans:ital,wght@0,100..900;1,100..900&amp;family=Roboto+Slab:wght@100..900&amp;display=swap" rel="stylesheet"/>
            </head>
            <body>
                <xsl:apply-templates/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:teiCorpus">
        <div class="top">
            <div class="topLeft">
            <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title"/>
            </div>   
            <div class="topRight">
                <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:respStmt[1]/tei:resp"/>
                <br/>
                <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:respStmt[1]/tei:name"/>
            </div>
        </div>
        <nav>
            <ul>
                <xsl:for-each select="//tei:TEI">
                    <li>
                        <a href="#tei-{position()}">
                           Contributo <xsl:value-of select="position()"/>
                        </a>
                    </li>
                </xsl:for-each>
            </ul>
        </nav>
        <xsl:apply-templates select="tei:TEI"/>
        <div class="footer">
            <xsl:apply-templates select="tei:teiHeader"/>
        </div>
    </xsl:template>
    
    <xsl:template match="tei:teiHeader" mode="#default">
        <div>
            <xsl:value-of select="tei:fileDesc/tei:editionStmt/tei:edition"/>
        </div>
        <div>
            <xsl:value-of select="tei:fileDesc/tei:editionStmt/tei:respStmt[1]/tei:resp"/>
            <br/>
            <xsl:value-of select="tei:fileDesc/tei:editionStmt/tei:respStmt[1]/tei:name"/>
        </div>
        <div>
            <xsl:value-of select="tei:fileDesc/tei:publicationStmt/tei:authority"/>
        </div>
        <div>
            Creato a <xsl:value-of select="tei:profileDesc/tei:creation/tei:placeName"/> il <xsl:value-of select="tei:profileDesc/tei:creation/tei:date"/>
        </div>
        <div>
            <xsl:value-of select="tei:encodingDesc/tei:projectDesc/tei:p"/>
        </div>
    </xsl:template>

    <xsl:template match="tei:TEI">
        <div class="tei" id="tei-{position()}">
            <xsl:apply-templates select="tei:text"/>
            <xsl:apply-templates select="tei:facsimile"/>
        </div>
    </xsl:template>
    
    <xsl:template match="tei:facsimile">
        <div class="viewer" id="{generate-id()}">
            
            <xsl:attribute name="data-images">
                <xsl:value-of select="string-join(tei:surface/tei:graphic/@url, ',')" />
            </xsl:attribute>
            
            <img src="foto/{tei:surface[1]/tei:graphic/@url}" />
            <div class="buttons">
                <button class="previous">&lt;</button>
                <button class="next">></button>
            </div>
        </div>
    </xsl:template>

    
    <xsl:template match="tei:text">
        <div class="leftDiv">
        <xsl:apply-templates/>
        </div>
    </xsl:template>
    
    <xsl:template match="tei:pb" mode="#default">
        <div class="page">
            — Pagina <xsl:number level="any" count="tei:pb" from="tei:TEI"/>
        </div>
    </xsl:template>
    
    <xsl:template match="tei:div[@type='intestazione']" mode="#default">
        <div class="intestazione">
            <xsl:apply-templates/>
        </div>
    </xsl:template>
    <xsl:template match="tei:head[@type='main']" mode="#default">
        <div class="Hmain">
            <xsl:apply-templates/>
        </div>
    </xsl:template>
    <xsl:template match="tei:head[@type='subtitle']" mode="#default">
        <div class="Hsub">
            <xsl:apply-templates/>
        </div>
    </xsl:template>
        
    <xsl:template match="tei:metamark[@function='sectionDivider']" mode="#default">
        <div class="sectionDivider">
            <xsl:apply-templates/>
        </div>
    </xsl:template>
    
    <xsl:template match="tei:*[@rend='italic']" mode="#default">
        <span class="{@rend}">
            <xsl:apply-templates/>
        </span>
    </xsl:template>
    
    <xsl:template match="tei:lg" mode="#default">
        <div class="stanza">   
            <xsl:apply-templates/>
        </div>
    </xsl:template>
    <xsl:template match="tei:l" mode="#default">
        <div class="verso">   
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <xsl:template match="tei:choice" mode="#default">
        <xsl:apply-templates select="tei:abbr | tei:corr"/>
    </xsl:template>
    <xsl:template match="tei:abbr | tei:corr" mode="#default">
        <xsl:apply-templates/>
    </xsl:template>
    
    <xsl:template match="tei:p[@xml:id='p_1_ammazzatoio']" mode="#default">
        <div style="margin-bottom:5px">
            <xsl:apply-templates/>
        </div>
    </xsl:template>
    
    <xsl:template match="tei:lb" mode="#default">
        <br/> 
    </xsl:template>

    <xsl:template match="tei:div[@type='closer']" mode="#default">
        <div class="closer">
           <xsl:apply-templates/> 
        </div>
    </xsl:template>


</xsl:stylesheet>
