# Photo Metadata Script v3.0
#
# Script was written in 2019.
#
# This script was written for use on the family archive.
# It was written on a MacOS computer so there might be some command length issues running
# the individual lines on a Windows machine. This script Is To Show how the metadata was
# written and make it repeatable.  Year tagging goes up through 2025 and may need to be 
# updated if used past that date. 
#
# The tool Exiftool must be downloaded and in the system path for this to work
#
# For Maximum Compatibility Across all Platforms - XMP, IPTC, and EXIF Metadata will be
# edited
#
# Changelog
# 6-5-2019 - Added in Logging
# 6-10-2019 - Added in Catalog Option 
# 6-11-2019 - Added in PDF Support
# 12-11-2025 - generic cleanup
#
#
#
start=`date +%s`
clear
#
#
# read -p "Verify That You Are In The Correct Directory and Your Backups Are Not Needed.   Hit Any Key To Continue...."
# Start of Pre-Operations
# System Variables
msl1=$(date +"%m_%d_%Y")
msl=/temp/metadatascript/$msl1/logs/metadatascriptlog_$msl1.txt
msc1=/temp/metadatascript/$msl1/catalog/file1.txt
msc2=/temp/metadatascript/$msl1/catalog/file2.txt
msc3=/temp/metadatascript/$msl1/catalog/Files.csv
#Performing Cleanup of Previous Runs
# Cleanup Strings
Echo $(date +%Y-%m-%d_%H-%M-%S) Performing Cleanup of Failed Runs
rm -rf /temp/metadatascript
# Building Environment
Echo $(date +%Y-%m-%d_%H-%M-%S) Building Environment
mkdir -p /temp/metadatascript/$msl1/logs
mkdir -p /temp/metadatascript/$msl1/backup/images
mkdir -p /temp/metadatascript/$msl1/backup/docs
mkdir -p /temp/metadatascript/$msl1/originalmeta
mkdir -p /temp/metadatascript/$msl1/changedmeta
mkdir -p /temp/metadatascript/$msl1/script
mkdir -p /temp/metadatascript/$msl1/catalog
# Start Logging
echo $(date +%Y-%m-%d_%H-%M-%S) Starting Metadata Script | tee -a $msl
echo $(date +%Y-%m-%d_%H-%M-%S) Configured System Variables and Created Output Directories| tee -a $msl
#
# Catalog
#echo $(date +%Y-%m-%d_%H-%M-%S) Collecting Archive Catalog| tee -a $msl
ls -R "/volumes/Drive/Family Media" | grep '.jpg' >$msc1 2> /dev/null
ls -R "/volumes/Drive/Family Media" | grep '.png' >>$msc1 2> /dev/null
ls -R "/volumes/Drive/Family Media" | grep '.pdf' >>$msc1 2> /dev/null
ls -R "/volumes/Drive/Family Media" | grep '.doc' >>$msc1 2> /dev/null
ls -R "/volumes/Drive/Family Media" | grep '.xls' >>$msc1 2> /dev/null
ls -R "/volumes/Drive/Family Media" | grep '.txt' >>$msc1 2> /dev/null
sed 's/,/ /g' /temp/metadatascript/$msl1/catalog/file1.txt >/temp/metadatascript/$msl1/catalog/file2.txt
sed 's/.jpg/,jpg/g' /temp/metadatascript/$msl1/catalog/file2.txt >/temp/metadatascript/$msl1/catalog/file1.txt
sed 's/.png/,png/g' /temp/metadatascript/$msl1/catalog/file1.txt >/temp/metadatascript/$msl1/catalog/file2.txt
sed 's/.pdf/,pdf/g' /temp/metadatascript/$msl1/catalog/file2.txt >/temp/metadatascript/$msl1/catalog/file1.txt
sed 's/.doc/,doc/g' /temp/metadatascript/$msl1/catalog/file1.txt >/temp/metadatascript/$msl1/catalog/file2.txt
sed 's/.xls/,xls/g' /temp/metadatascript/$msl1/catalog/file2.txt >/temp/metadatascript/$msl1/catalog/file1.txt
sed 's/ - /,/g' /temp/metadatascript/$msl1/catalog/file1.txt >/temp/metadatascript/$msl1/catalog/file2.txt
sed 's/  / /g' /temp/metadatascript/$msl1/catalog/file2.txt >/temp/metadatascript/$msl1/catalog/file1.txt
echo Date,People,Description,Location,File Format >/temp/metadatascript/$msl1/catalog/catalog.csv
Sort /temp/metadatascript/$msl1/catalog/file1.txt | uniq >/temp/metadatascript/$msl1/catalog/file2.txt
cat /temp/metadatascript/$msl1/catalog/file2.txt >>/temp/metadatascript/$msl1/catalog/catalog.csv
rm /temp/metadatascript/$msl1/catalog/file1.txt 2> /dev/null
rm /temp/metadatascript/$msl1/catalog/file2.txt 2> /dev/null
# 
#
# Backup Current Script
cp /scripts/metadataupdate /temp/metadatascript/$msl1/script 2> /dev/null
Echo $(date +%Y-%m-%d_%H-%M-%S) Backed Up Current Script | tee -a $msl
# Backup Current JPG Files
Echo $(date +%Y-%m-%d_%H-%M-%S) Backing Up Current JPG Files | tee -a $msl
Echo $(date +%Y-%m-%d_%H-%M-%S) Backing Up Current PDF Files | tee -a $msl
cp *.jpg /temp/metadatascript/$msl1/backup/images 2> /dev/null
cp *.pdf /temp/metadatascript/$msl1/backup/docs 2> /dev/null
Echo $(date +%Y-%m-%d_%H-%M-%S) Collecting Original Metadata | tee -a $msl
exiftool -csv *.jpg >/temp/metadatascript/$msl1/originalmeta/meta_$msl1.csv 2> /dev/null
echo $(date +%Y-%m-%d_%H-%M-%S) Starting Baseline File Configuration | tee -a $msl
# This line removes unnecessary information, cleans up the tagging information, and sets a baseline. The tagging information will be added back in later in the script.
exiftool -overwrite_original -personinimage= -ArtworkContentDescription= -subject="Family Archive" -catalogsets= -event= -sub-location= -LastKeywordXMP= -AboutCvTermCvId= -AboutCvTermId= -AboutCvTermName= -ArtworkSourceInventoryNo= -ArtworkStylePeriod= -ArtworkSourceInvURL= -ArtworkDateCreated= -ArtworkCreatorID= -ArtworkLicensorID= -ArtworkCopyrightOwnerID= -ArtworkContributionDescription= -AboutCvTermRefinedAbout= -AdditionalModelInformation= -Software= -hostcomputer= -intellectualgenre= -OriginalTransmissionReference= -scene= -ApplicationRecordVersion= -EmbeddedEncodedRightsExpr= -EmbeddedEncodedRightsExprType= -GenreCvId= -GenreCvTermId= -GenreCvTermName= -DigitalImageGUID= -DigitalSourceType= -SubjectCode= -CreatorTool= -CreatorCity= -CreatorCountry= -CreatorAddress= -CreatorPostalCode= -CreatorRegion= -CreatorWorkURL= -about= -usercomment= -artist="Sample Family" -copyrightownername="Sample Family" -copyright="Sample Family, All Rights Reserved" -copyrightflag=True -objectattributereference=Family -instructions="This Image is Part of the Sample Family Archive.  It is meant to allow for future generations to have a historical record" -by-line="someone@somewhere.com" -by-linetitle="Original Compiler" -CountryCode=US -Country-PrimaryLocationName="United States" -province-state=Ohio -CreatorWorkEmail="someone@somewhere.com" -RecordMode=JPEG -type=photo  -CreatorWorkTelephone= -ArtworkCircaDateCreated= -Country-PrimaryLocationCode= -SubjectReference= -EmbeddedEncodedRightsExprLangID= -GenreCvTermRefinedAbout= -LinkedEncodedRightsExpr= -LinkedEncodedRightsExprType= -LinkedEncodedRightsExprLangID= -LocationCreatedCity= -LocationShownLocationId= -LocationShownProvinceState= -LocationCreatedLocationId= -LocationCreatedProvinceState= -LocationCreatedSublocation= -LocationCreatedWorldRegion= -LocationShownCity= -LocationShownCountryCode= -LocationShownSublocation= -LocationShownWorldRegion= -ModelAge= -OrganisationInImageCode= -OrganisationInImageName= -PersonInImageCvTermCvId= -PersonInImageCvTermId= -PersonInImageCvTermName= -PersonInImageCvTermRefinedAbout= -PersonInImageId= -ProductInImageDescription= -ProductInImageGTIN= -ProductInImageName= -RegistryEntryRole= -RegistryItemID= -RegistryOrganisationID= -city= -Country= -source= -state= -TransmissionReference= -CopyrightOwnerID= -ImageCreatorID= -ImageSupplierID= -LicensorCity= -LicensorExtendedAddress= -LicensorID= -LicensorPostalCode= -LicensorRegion= -LicensorStreetAddress= -LicensorTelephone1= -LicensorTelephone2= -LicensorURL= -MinorModelAgeDisclosure= -ModelReleaseID= -ModelReleaseStatus= -PropertyReleaseID= -Rating= -UsageTerms= -WebStatement= -ZoomSourceWidth=0 -ZoomTargetWidth=0 -PropertyReleaseStatus= -CreatorTool=Creeva -ImageSupplierImageID= -objectname= *.jpg >>$msl 2> /dev/null
#
Exiftool -overwrite_original -Author="Sample Person someone@somewhere.com" -copyright="Sample Family, All Rights Reserved" -creator="Sample Person someone@somewhere.com"  -Subject="Family History" '-Title<${filename;s/\..*?$//}' *.pdf >>$msl 2> /dev/null
# Keywords
#
# Keywords are tags used by many software programs.  I wanted to include some high level tags,
# but mostly this is so the person information is included in the metadata of a file. In the GPS
# section location tags are also included. 
#
# Generic Keywords/Tags (Alphabetical Order)
Echo $(date +%Y-%m-%d_%H-%M-%S) Starting Generic Keyword Tagging | tee -a $msl
exiftool -overwrite_original -subject+="Alumni" *Alumni*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Anniversary" -Event="Anniversary" *Anniversary*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Band" *Band*.jpg >>$msl 2> /dev/null >>$msl
exiftool -overwrite_original -subject+="Baptism" -Event="Baptism" *Baptism*.jpg  >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Birthday" -Event="Birthday" *Birthday*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Christmas" -Event="Christmas" *Christmas*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Church" *Church*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Concert" -Event="Concert" *Concert*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Easter" -Event="Easter" *Easter*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Halloween" -Event="Halloween" *Halloween*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Kindergarten" -tagslist+="Kindergarten" *Kindergarten*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Negative" *Negative*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="New Years Eve" -Event="New Years Eve" *New\ Year*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Pool" *Pool*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Portrait" *Portrait*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Preschool" *Preschool*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Reunion" -Event="Reunion" *Reunion*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Santa" *Santa*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="School" *School*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Vacation" -Event="Vacation" *Vacation*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Wedding" -Event="Wedding" *Wedding*.jpg >>$msl 2> /dev/null
echo $(date +%Y-%m-%d_%H-%M-%S) Starting People Tags | tee -a $msl
# People Keywords/Tags
#
# Immediate Family
echo $(date +%Y-%m-%d_%H-%M-%S) Starting Immediate Family People Tags >>$msl
exiftool -overwrite_original -subject+="Sample Person" -personinimage+="Sample Person" *Sample\ Person*.jpg  >>$msl 2> /dev/null

#
# GPS Information
#
echo $(date +%Y-%m-%d_%H-%M-%S) Starting GPS Configuration | tee -a $msl
#
# Strips GPS Information (Only Used up to 2009)
exiftool -overwrite_original -gps:all= -xmp:geotag= 18*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -gps:all= -xmp:geotag= 19*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -gps:all= -xmp:geotag= 200*.jpg >>$msl 2> /dev/null
#
# Add GPS and Tags Information for Known Locations
#
# States
#
exiftool -overwrite_original -subject+="Ohio" *Ohio*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="Ohio" *,\ OH*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="New\ Jersey" *New Jersey*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="New\ Jersey" *,\ NJ*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="New\ York" *New\ York*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="New\ York" *,\ NY*.jpg >>$msl 2> /dev/null
#Locations

#
# Cincinnati Zoo
exiftool -overwrite_original 1977*Cincinnati\ Zoo*.jpg -gpslatitude=40.1036925 -gpslongitude=-84.6174375 -gpslatituderef=N -gpslongituderef=W >>$msl 2> /dev/null

#
# Knoxville, TN
#
exiftool -overwrite_original *Knoxville*.jpg -gpslatitude=35.9604 -gpslongitude=-83.920999 -gpslatituderef=N -gpslongituderef=W >>$msl 2> /dev/null
#
# Cedar Point
#
exiftool -overwrite_original 19*Cedar\ Point*.jpg -gpslatitude=41.431235 -gpslongitude=-82.618454 -gpslatituderef=N -gpslongituderef=W >>$msl 2> /dev/null
#
# North Olmsted
#
exiftool -overwrite_original 19*North\ Olmsted*.jpg -gpslatitude=41.4156 -gpslongitude=-81.923499-gpslatituderef=N -gpslongituderef=W >>$msl 2> /dev/null
#
# Disney World
exiftool -overwrite_original 19*Disney\ World*.jpg -gpslatitude=28.564435 -gpslongitude=-81.475937 -gpslatituderef=N -gpslongituderef=W >>$msl 2> /dev/null
#
# Date and Time Information and Year Tags
#
# We only modify the dates on the pictures up through 2004, with the advent of digital cameras
# the date information "should" be mostly accurate.   Some files that have been downloaded from
# web sites may have adjusted the date information.  To fix those files, work would have to be 
# done manually. 2005 and beyond 
#
#
echo $(date +%Y-%m-%d_%H-%M-%S) Starting Date and Time Configuration | tee -a $msl
exiftool -overwrite_original -subject+="1800" -AllDates="1800:01:01 12:00:00" 1800*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1900" -AllDates="1900:01:01 12:00:00" 1900*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1901" -AllDates="1901:01:01 12:00:00" 1901*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1902" -AllDates="1902:01:01 12:00:00" 1902*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1903" -AllDates="1903:01:01 12:00:00" 1903*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1904" -AllDates="1904:01:01 12:00:00" 1904*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1905" -AllDates="1905:01:01 12:00:00" 1905*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1906" -AllDates="1906:01:01 12:00:00" 1906*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1907" -AllDates="1907:01:01 12:00:00" 1907*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1908" -AllDates="1908:01:01 12:00:00" 1908*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1909" -AllDates="1909:01:01 12:00:00" 1909*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1910" -AllDates="1910:01:01 12:00:00" 1910*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1911" -AllDates="1911:01:01 12:00:00" 1911*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1912" -AllDates="1912:01:01 12:00:00" 1912*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1913" -AllDates="1913:01:01 12:00:00" 1913*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1914" -AllDates="1914:01:01 12:00:00" 1914*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1915" -AllDates="1915:01:01 12:00:00" 1915*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1916" -AllDates="1916:01:01 12:00:00" 1916*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1917" -AllDates="1917:01:01 12:00:00" 1917*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1918" -AllDates="1918:01:01 12:00:00" 1918*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1919" -AllDates="1919:01:01 12:00:00" 1919*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1920" -AllDates="1920:01:01 12:00:00" 1920*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1921" -AllDates="1921:01:01 12:00:00" 1921*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1922" -AllDates="1922:01:01 12:00:00" 1922*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1923" -AllDates="1923:01:01 12:00:00" 1923*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1924" -AllDates="1924:01:01 12:00:00" 1924*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1925" -AllDates="1925:01:01 12:00:00" 1925*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1926" -AllDates="1926:01:01 12:00:00" 1926*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1927" -AllDates="1927:01:01 12:00:00" 1927*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1928" -AllDates="1928:01:01 12:00:00" 1928*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1929" -AllDates="1929:01:01 12:00:00" 1929*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1929" -AllDates="1929:11:01 12:00:00" 1929-11-01*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1930" -AllDates="1930:01:01 12:00:00" 1930*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1931" -AllDates="1931:01:01 12:00:00" 1931*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1932" -AllDates="1932:01:01 12:00:00" 1932*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1933" -AllDates="1933:01:01 12:00:00" 1933*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1934" -AllDates="1934:01:01 12:00:00" 1934*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1935" -AllDates="1935:01:01 12:00:00" 1935*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1936" -AllDates="1936:01:01 12:00:00" 1936*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1937" -AllDates="1937:01:01 12:00:00" 1937*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1937:06:26 12:00:00" 1937-06-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1938" -AllDates="1938:01:01 12:00:00" 1938*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1939" -AllDates="1939:01:01 12:00:00" 1939*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1940" -AllDates="1940:01:01 12:00:00" 1940*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1941" -AllDates="1941:01:01 12:00:00" 1941*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1942" -AllDates="1942:01:01 12:00:00" 1942*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1942:06:01 12:00:00" 1942-06-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1943" -AllDates="1943:01:01 12:00:00" 1943*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1944" -AllDates="1944:01:01 12:00:00" 1944*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1945" -AllDates="1945:01:01 12:00:00" 1945*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1946" -AllDates="1946:01:01 12:00:00" 1946*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1947" -AllDates="1947:01:01 12:00:00" 1947*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1948" -AllDates="1948:01:01 12:00:00" 1948*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1949" -AllDates="1949:01:01 12:00:00" 1949*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1950" -AllDates="1950:01:01 12:00:00" 1950*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1951" -AllDates="1951:01:01 12:00:00" 1951*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1952" -AllDates="1952:01:01 12:00:00" 1952*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1953" -AllDates="1953:01:01 12:00:00" 1953*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1954" -AllDates="1954:01:01 12:00:00" 1954*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1955" -AllDates="1955:01:01 12:00:00" 1955*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1955:08:01 12:00:00" 1955-08-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1956" -AllDates="1956:01:01 12:00:00" 1956*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1956:04:25 12:00:00" 1956-04-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1957" -AllDates="1957:01:01 12:00:00" 1957*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1958" -AllDates="1958:01:01 12:00:00" 1958*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1959" -AllDates="1959:01:01 12:00:00" 1959*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1959:08:19 12:00:00" 1959-08-19*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1959:12:25 12:00:00" 1959-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1960" -AllDates="1960:01:01 12:00:00" 1960*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1960:06:01 12:00:00" 1960-06-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1960:07:01 12:00:00" 1960-07-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1960:08:01 12:00:00" 1960-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1960:12:25 12:00:00" 1960-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1961" -AllDates="1961:01:01 12:00:00" 1961*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1961:05:01 12:00:00" 1961-05-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1961:08:19 12:00:00" 1961-08-19*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1962" -AllDates="1962:01:01 12:00:00" 1962*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1961:10:01 12:00:00" 1961-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1961:12:01 12:00:00" 1961-12-01*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1963" -AllDates="1963:01:01 12:00:00" 1963*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1964" -AllDates="1964:01:01 12:00:00" 1964*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1964:12:25 12:00:00" 1964-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1965" -AllDates="1965:01:01 12:00:00" 1965*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1965:05:01 12:00:00" 1965-05-01*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1965:08:01 12:00:00" 1965-08-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1966" -AllDates="1966:01:01 12:00:00" 1966*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1966:12:25 12:00:00" 1966-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1967" -AllDates="1967:01:01 12:00:00" 1967*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1968" -AllDates="1968:01:01 12:00:00" 1968*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1968:10:01 12:00:00" 1968-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1969" -AllDates="1969:01:01 12:00:00" 1969*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1969:09:29 12:00:00" 1961-09-29*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1970" -AllDates="1970:01:01 12:00:00" 1970*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1971" -AllDates="1971:01:01 12:00:00" 1971*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1971:12:25 12:00:00" 1971-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1972" -AllDates="1972:01:01 12:00:00" 1972*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1973" -AllDates="1973:01:01 12:00:00" 1973*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1974" -AllDates="1974:01:01 12:00:00" 1974*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1975" -AllDates="1975:01:01 12:00:00" 1975*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1975:12:20 12:00:00" 1975-12-20*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1976" -AllDates="1976:01:01 12:00:00" 1976*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1976:07:04 12:00:00" 1976-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1976:08:01 12:00:00" 1976-08-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1976:09:01 12:00:00" 1976-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1976:10:01 12:00:00" 1976-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1976:11:01 12:00:00" 1976-11-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1976:12:01 12:00:00" 1976-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1976:12:25 12:00:00" 1976-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1977" -AllDates="1977:01:01 12:00:00" 1977*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:01:01 12:00:00" 1977-01-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:04:01 12:00:00" 1977-04-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:05:01 12:00:00" 1977-05-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:05:08 12:00:00" 1977-05-08*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:07:01 12:00:00" 1977-07-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:07:04 12:00:00" 1977-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:07:24 12:00:00" 1977-07-24*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:10:01 12:00:00" 1977-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:12:01 12:00:00" 1977-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1977:12:25 12:00:00" 1977-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1978" -AllDates="1978:01:01 12:00:00" 1978*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1978:01:01 12:00:00" 1978-01-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1978:03:26 12:00:00" 1978-03-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1978:06:26 12:00:00" 1978-06-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1978:07:01 12:00:00" 1978-07-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1978:07:04 12:00:00" 1978-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1978:12:01 12:00:00" 1978-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1978:12:25 12:00:00" 1978-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1979" -AllDates="1979:01:01 12:00:00" 1979*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1979:01:01 12:00:00" 1979-01-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1979:02:01 12:00:00" 1979-02-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1979:07:04 12:00:00" 1979-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1979:10:01 12:00:00" 1979-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1979:12:01 12:00:00" 1979-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1979:12:25 12:00:00" 1979-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1980" -AllDates="1980:01:01 12:00:00" 1980*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:03:01 12:00:00" 1980-03-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:07:01 12:00:00" 1980-07-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:07:04 12:00:00" 1980-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:08:02 12:00:00" 1980-08-02*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:09:13 12:00:00" 1980-09-13*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:10:01 12:00:00" 1980-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:10:31 12:00:00" 1980-10-31*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:12:01 12:00:00" 1980-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:12:25 12:00:00" 1980-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1980:12:31 12:00:00" 1980-12-31*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1981" -AllDates="1981:01:01 12:00:00" 1981*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1981:04:01 12:00:00" 1981-04-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1981:04:19 12:00:00" 1981-04-19*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1981:05:01 12:00:00" 1981-05-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1981:05:30 12:00:00" 1981-05-30*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1981:07:04 12:00:00" 1981-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1981:12:01 12:00:00" 1981-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1981:12:25 12:00:00" 1981-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1982" -AllDates="1982:01:01 12:00:00" 1982*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1982:01:26 12:00:00" 1982-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1982:02:01 12:00:00" 1982-02-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1982:04:17 12:00:00" 1982-04-17*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1982:07:01 12:00:00" 1982-07-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1982:10:09 12:00:00" 1982-10-09*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1982:12:01 12:00:00" 1982-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1983" -AllDates="1983:01:01 12:00:00" 1983*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1983:01:26 12:00:00" 1983-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1983:09:01 12:00:00" 1983-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1983:12:01 12:00:00" 1983-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1983:12:25 12:00:00" 1983-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1984" -AllDates="1984:01:01 12:00:00" 1984*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1984:01:26 12:00:00" 1984-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1984:04:01 12:00:00" 1984-04-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1984:09:01 12:00:00" 1984-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1984:12:25 12:00:00" 1984-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1985" -AllDates="1985:01:01 12:00:00" 1985*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:01:01 12:00:00" 1985-01-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:01:26 12:00:00" 1985-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:04:01 12:00:00" 1985-04-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:07:04 12:00:00" 1985-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:09:01 12:00:00" 1985-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:10:01 12:00:00" 1985-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:12:01 12:00:00" 1985-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1985:12:25 12:00:00" 1985-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1986" -AllDates="1986:01:01 12:00:00" 1986*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:01:26 12:00:00" 1986-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:05:01 12:00:00" 1986-05-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:05:25 12:00:00" 1986-05-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:07:04 12:00:00" 1986-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:09:01 12:00:00" 1986-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:09:05 12:00:00" 1986-09-05*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:12:01 12:00:00" 1986-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:12:24 12:00:00" 1986-12-24*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1986:12:25 12:00:00" 1986-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1987" -AllDates="1987:01:01 12:00:00" 1987*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1987:01:26 12:00:00" 1987-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1987:05:01 12:00:00" 1987-05-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1987:09:01 12:00:00" 1987-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1987:12:01 12:00:00" 1987-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1987:12:25 12:00:00" 1987-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1988" -AllDates="1988:01:01 12:00:00" 1988*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1988:01:26 12:00:00" 1988-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1988:04:03 12:00:00" 1988-04-03*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1988:08:01 12:00:00" 1988-08-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1988:09:01 12:00:00" 1988-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1988:10:01 12:00:00" 1988-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1988:12:01 12:00:00" 1988-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1988:12:25 12:00:00" 1988-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1989" -AllDates="1989:01:01 12:00:00" 1989*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1989:03:23 12:00:00" 1989-03-23*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1989:05:10 12:00:00" 1989-05-10*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1989:07:04 12:00:00" 1989-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1989:10:01 12:00:00" 1989-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1989:12:25 12:00:00" 1989-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1990" -AllDates="1990:01:01 12:00:00" 1990*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1990:04:15 12:00:00" 1990-04-15*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1990:10:01 12:00:00" 1990-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1990:12:25 12:00:00" 1990-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1991" -AllDates="1991:01:01 12:00:00" 1991*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1991:07:04 12:00:00" 1991-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1991:09:01 12:00:00" 1991-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1991:10:01 12:00:00" 1991-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1992" -AllDates="1992:01:01 12:00:00" 1992*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1992:01:26 12:00:00" 1992-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1992:04:19 12:00:00" 1992-04-19*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1992:07:04 12:00:00" 1992-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1992:08:09 12:00:00" 1992-08-09*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1992:09:01 12:00:00" 1992-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1992:12:25 12:00:00" 1992-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1993" -AllDates="1993:01:01 12:00:00" 1993*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1993:01:16 12:00:00" 1993-01-16*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1993:01:26 12:00:00" 1993-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1993:07:04 12:00:00" 1993-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1993:08:08 12:00:00" 1993-08-08*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1993:09:01 12:00:00" 1993-09-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1993:12:01 12:00:00" 1993-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1994" -AllDates="1994:01:01 12:00:00" 1994*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1994:03:07 12:00:00" 1994-03-07*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1994:05:30 12:00:00" 1994-05-30*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1994:06:01 12:00:00" 1994-06-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1994:06:25 12:00:00" 1994-06-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1994:08:08 12:00:00" 1994-08-08*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1994:12:25 12:00:00" 1994-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1995" -AllDates="1995:01:01 12:00:00" 1995*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1995:01:26 12:00:00" 1995-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1996" -AllDates="1996:01:01 12:00:00" 1996*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1996:10:31 12:00:00" 1996-10-31*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1997" -AllDates="1997:01:01 12:00:00" 1997*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1997:01:26 12:00:00" 1997-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1997:05:19 12:00:00" 1997-05-19*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1998" -AllDates="1998:01:01 12:00:00" 1998*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1998:01:26 12:00:00" 1998-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1998:07:04 12:00:00" 1998-07-04*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1998:07:21 12:00:00" 1998-07-21*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1998:10:01 12:00:00" 1998-10-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1998:10:31 12:00:00" 1998-10-31*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="1999" -AllDates="1999:01:01 12:00:00" 1999*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1999:01:26 12:00:00" 1999-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1999:05:17 12:00:00" 1999-05-17*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1999:11:01 12:00:00" 1999-11-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1999:12:01 12:00:00" 1999-12-00*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="1999:12:25 12:00:00" 1999-12-25*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2000" -AllDates="2000:01:01 12:00:00" 2000*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="2000:01:26 12:00:00" 2000-01-26*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2001" -AllDates="2001:01:01 12:00:00" 2001*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2002" -AllDates="2002:01:01 12:00:00" 2002*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2003" -AllDates="2003:01:01 12:00:00" 2003*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="2003:01:03 12:00:00" 2003-01-03*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -AllDates="2003:03:29 12:00:00" 2003-03-29*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2004" -AllDates="2004:01:01 12:00:00" 2004*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2005" 2005*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2006" 2006*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2007" 2007*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2008" 2008*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2009" 2009*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2010" 2010*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2011" 2011*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2012" 2012*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2013" 2013*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2014" 2014*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2015" 2015*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2016" 2016*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2017" 2017*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2018" 2018*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2019" 2019*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2020" 2020*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2021" 2021*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2022" 2022*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2023" 2023*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2024" 2024*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2025" 2025*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2026" 2026*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2027" 2027*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2028" 2028*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="2029" 2029*.jpg >>$msl 2> /dev/null
#
# Month Tages
#
# This is to add the month tags separately from the original dates to make sure it runs on 
# on all files. 
#
echo $(date +%Y-%m-%d_%H-%M-%S) Starting Month Tags | tee -a $msl
exiftool -overwrite_original -subject+="January" *-01-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="February" *-02-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="March" *-03-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="April" *-04-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="May" *-05-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="June" *-06-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="July" *-07-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="August" *-08-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="September" *-09-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="October" *-10-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="November" *-11-*.jpg >>$msl 2> /dev/null
exiftool -overwrite_original -subject+="December" *-12-*.jpg >>$msl 2> /dev/null
#
# Final Metadata Sync
#
echo $(date +%Y-%m-%d_%H-%M-%S) Performing Final Metadata Sync | tee -a $msl
exiftool -overwrite_original "-DateTime<datetimeoriginal" "-MetadataDate<datetimeoriginal" "-ModificationDate<datetimeoriginal"  "-keywords<subject" "-HierarchicalSubject<subject" "-catalogsets<subject" "-tagslist<subject" "-personinimagename<personinimage" "-PersonInImageDescription<personinimage" "-imagecreatorname<artist" "-imagesuppliername<artist" "-copyrightownername<artist" "-ownername<artist" "-rights<copyright" "-copyrightnotice<copyright" "-specialinstructions<instructions" "-headline<filename" "-comment<filename" "-title<filename" "-usercomment<filename" "-caption<filename" "-description<filename" "-imagedescription<filename" "-caption-abstract<filename" "-xptitle<filename" "-xpcomment<filename" "-Writer-editor<by-line" "-Location<CountryCode" "-LocationCreatedCity<city" "-LocationCreatedProvinceState<state" "-LocationCreatedCountryCode<CountryCode" "-LocationCreatedCountryName<Country-PrimaryLocationName" "-LocationShownCountryName<Country-PrimaryLocationName" "-LocationShownCity<city" "-LocationShownProvinceState<state" "-AuthorsPosition<by-linetitle" "-CaptionWriter<by-line" "-credit<artist" "-LicensorCountry<Country-PrimaryLocationName" "-LicensorEmail<CreatorWorkEmail" "-LicensorName<artist"  "-DocumentName<filename"  "-creator<artist" *.jpg >>$msl 2> /dev/null
# Post Script Cleanup
echo $(date +%Y-%m-%d_%H-%M-%S) Collecting Changed Metadata | tee -a $msl
exiftool -csv *.jpg >/temp/metadatascript/$msl1/changedmeta/meta_$msl1.csv 2> /dev/null
end=`date +%s`
runtime=$((end-start))
Echo The Script Has Completed.  Verify Results To See If The Backup Files Are Needed. Script Took $runtime Seconds To Complete.
