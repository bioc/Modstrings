#' @include Modstrings.R

################################################################################
# This file contains helper functions only, which are used to generate and 
# maintain the dictionaries
################################################################################

# loading/writing tab delimited file

# .write_to_tab <- function(df,file,header = TRUE){
#   if(header) {
#     input <- paste0(colnames(df),collapse = "\t")
#   } else {
#     input <- c()
#   }
#   input <- c(input,
#              unlist(lapply(seq_len(nrow(df)),
#                            function(i){
#                              paste0(df[i,,drop=TRUE],collapse = "\t")
#                            })))
#   writeLines(input,
#              con = file,
#              useBytes = TRUE)
# }
# .load_from_tab_to_DataFrame <- function(file, sep = "\t"){
#   as(read.delim(file,
#                 encoding = "UTF-8",
#                 sep = sep,
#                 quote = "",
#                 stringsAsFactors = FALSE),"DataFrame")
# }

# Dictionaries

# for modomics sanitization ----------------------------------------------------

# new_modomics <- .load_from_tab_to_DataFrame("new_modomics.csv",";")
# new_modomics <- new_modomics[substr(new_modomics$Short.Name,1,1) != "p" | 
#                                stringr::str_detect(new_modomics$Short.Name,"2'3'cp"),]
# MOD_RNA_DICT_MODOMICS <- read.delim("inst/extdata/modomics_modifications.txt",
#                                     header = TRUE,
#                                     quote = "",
#                                     stringsAsFactors = FALSE)
# # new ones, manual fixed in modomics_modifications.txt
# new_modomics[!(new_modomics$Short.Name %in% MOD_RNA_DICT_MODOMICS$short_name),]
# 
# # Create DICT Modomics
# MOD_RNA_DICT_MODOMICS <- MOD_RNA_DICT_MODOMICS[c("abbrev","short_name","name")]
# colnames(MOD_RNA_DICT_MODOMICS) <- c("mods_abbrev","short_name","name")
# MOD_RNA_DICT_MODOMICS <- DataFrame(MOD_RNA_DICT_MODOMICS)
# usethis::use_data(MOD_RNA_DICT_MODOMICS,overwrite = TRUE)

# for tRNAdb sanitization ------------------------------------------------------

# new_tRNAdb <- .load_from_tab_to_DataFrame("new_tRNAdb.csv","\t")
# new_tRNAdb$symbol <- stringr::str_trim(new_tRNAdb$symbol)
# new_tRNAdb$name <- stringr::str_trim(new_tRNAdb$name)
# 
# MOD_RNA_DICT_TRNADB <- read.delim("inst/extdata/tRNAdb_modifications.txt",
#                                   header = TRUE,
#                                   quote = "",
#                                   stringsAsFactors = FALSE)
# # new ones, manual fixed in modomics_modifications.txt
# MOD_RNA_DICT_TRNADB[!(MOD_RNA_DICT_TRNADB$short_name %in% new_tRNAdb$symbol),]
# new_tRNAdb[!(new_tRNAdb$symbol %in% MOD_RNA_DICT_TRNADB$short_name),]
# 
# # Create DICT tRNA db
# # Fix some errors in tRNA db nomenclature 
# MOD_RNA_DICT_TRNADB[MOD_RNA_DICT_TRNADB$short_name == "1MA","short_name"] <- "m1A" # same modomics code
# MOD_RNA_DICT_TRNADB[MOD_RNA_DICT_TRNADB$short_name == "pyyW","short_name"] <- "yW" # conversion to nucleoside
# MOD_RNA_DICT_TRNADB[MOD_RNA_DICT_TRNADB$short_name == "4OC","short_name"] <- "m4Cm" # same modomics code
# MOD_RNA_DICT_TRNADB[MOD_RNA_DICT_TRNADB$short_name == "A1I9V","short_name"] <- "m5s2U" # same modomics code
# MOD_RNA_DICT_TRNADB[MOD_RNA_DICT_TRNADB$short_name == "A1L3O","short_name"] <- "ho5U" # same modomics code
# MOD_RNA_DICT_TRNADB[MOD_RNA_DICT_TRNADB$short_name == "AG9","short_name"] <- "C+" # same modomics code
# MOD_RNA_DICT_TRNADB[MOD_RNA_DICT_TRNADB$short_name == "MKX","short_name"] <- "ct6A" # same modomics code
# 
# MOD_RNA_DICT_TRNADB <- MOD_RNA_DICT_TRNADB[,c("abbrev","short_name","name")]
# colnames(MOD_RNA_DICT_TRNADB) <- c("mods_abbrev","short_name","name")
# MOD_RNA_DICT_TRNADB <- DataFrame(MOD_RNA_DICT_TRNADB)
# usethis::use_data(MOD_RNA_DICT_TRNADB,overwrite = TRUE)

################################################################################

# Working on the alphabets

# ModDNA alphabet -----------------------------------------------------------------

# modsDNA <- as(read.delim("inst/extdata/DNAmod_modifications.txt",
#                       encoding = "UTF-8", sep = " ", quote = "",
#                       stringsAsFactors = FALSE),"DataFrame")
# modsDNA$nc <- modsDNA$short_name

# ModRNA alphabet -----------------------------------------------------------------

# RNAmods_t <- read.delim("inst/extdata/tRNAdb_modifications.txt",
#                       header = TRUE,
#                       quote = "",
#                       stringsAsFactors = FALSE)
# RNAmods_t$nc <- ""
# 
# # Fix some errors in tRNA db nomenclature !! DON WRITE them to tRNAdb_modifications.txt
# # RNAmods_t[RNAmods_t$short_name == "1RN","short_name"] <- "N" # unnatural nucleotide with unknown orig base
# # RNAmods_t[RNAmods_t$short_name == "8AN","short_name"] <- "A" # unnatural nucleotide with adenosin orig base
# # RNAmods_t[RNAmods_t$short_name == "B8H","short_name"] <- "N" # unnatural nucleotide with unknown orig base
# # RNAmods_t[RNAmods_t$short_name == "C4J","short_name"] <- "N" # unnatural nucleotide with unknown orig base
# 
# # RNAmods_t[RNAmods_t$short_name == "12A","short_name"] <- "A" # unnatural nucleotide with adenosin orig base
# # RNAmods_t[RNAmods_t$short_name == "3AU","short_name"] <- "U" # unnatural nucleotide with uridine orig base
# # RNAmods_t[RNAmods_t$short_name == "7S3","short_name"] <- "A" # unnatural nucleotide with adenosin orig base
# # RNAmods_t[RNAmods_t$short_name == "A1L4U","short_name"] <- "U" # unnatural nucleotide with uridine orig base
# # RNAmods_t[RNAmods_t$short_name == "A1LZ3","short_name"] <- "N" # unnatural nucleotide with unknown orig base
# # RNAmods_t[RNAmods_t$short_name == "L3X","short_name"] <- "G" # unnatural nucleotide with guanosine orig base
# # RNAmods_t[RNAmods_t$short_name == "ZJS","short_name"] <- "A" # unnatural nucleotide with adenosin orig base
# 
# RNAmods_m <- read.delim("inst/extdata/modomics_modifications.txt",
#                       header = TRUE,
#                       quote = "",
#                       stringsAsFactors = FALSE)
# 
# # combine tRNA db and modomics alphabet
# add <- RNAmods_t[!(RNAmods_t$modomics_code %in% RNAmods_m$abbrev),]
# add <- add[,c("name","short_name","nc","orig_base","abbrev")]
# RNAmods_m <- RNAmods_m[,c("name","short_name","nc","orig_base","abbrev")]
# RNAmods <- rbind(RNAmods_m,add)
# RNAmods <- RNAmods[!duplicated(RNAmods$short_name),]

# 
# # fixes for certain characters, which are not compatible
# 
# RNAmods[RNAmods$short_name == "xU","abbrev"] <- "Ü"
# #RNAmods[RNAmods$short_name == "mcmo5Um","abbrev"] <- "Ä"
# #RNAmods[RNAmods$short_name == "m5Um","abbrev"] <- "¤"
# RNAmods[RNAmods$short_name == "f5C","abbrev"] <- "×"
# RNAmods[RNAmods$short_name == "ApppN","abbrev"] <- "ϩ"
# RNAmods[RNAmods$short_name == "N","abbrev"] <- ""
# RNAmods[RNAmods$orig_base == "X","orig_base"] <- "."
# 
# # # generating value and oneByteLetters in a sensible way for avoiding clashes
# # # and other things
# .add_oneByteLetters_to_moficiation_codes <- function(mods,
#                                                      base_codes,
#                                                      additional_base_codes){
#   mods$value <- 0L
#   mods$oneByteLetter <- 0L
#   # avoid clash with predefined codes
#   # assumes that non are part of mods
#   codes <- c(base_codes,additional_base_codes)
#   browser()
#   if(any(names(codes) %in% mods$abbrev)){
#     stop("Abbreviations cannot be the following characters: '",
#          paste(names(codes), collapse = "','"),
#          "'")
#   }
#   n <- nrow(mods) + length(codes)
#   # if less codes are needed than the highest of the base codes,
#   # generate less codes
#   n <- n - length(codes[codes > n])
#   ints <- as.integer(seq(n))
#   ints <- ints[!(ints %in% codes)]
#   # add integer value to codes
#   mods[mods$value == 0L,]$value <- ints
#   # since modifications can have more than one byte per character, create a
#   # dynamic letter to be used internally. This requires additional conversion
#   # for printing and saving, but not for computing
#   ###########
#   # 1. set the oneByteLetter from the abbreviations and check which are to
#   # long
#   mods$oneByteLetter <- mods$abbrev
#   f <- vapply(mods$oneByteLetter,
#               function(obl){
#                 length(charToRaw(obl)) > 1
#               },
#               logical(1))
#   f_neg <- which(!f) # not too long
#   f <- which(f) # too long
#   # 2. get all avialble one byte letters
#   oneByteLetter <- unlist(lapply(seq_len(255),
#                                  function(i){rawToChar(as.raw(i))}))
#   # 3. remove the default codes and the ones already present
#   oneByteLetter <- oneByteLetter[
#     !duplicated(oneByteLetter) &
#       !(oneByteLetter %in% names(codes)) &
#       !(oneByteLetter %in% mods$abbrev[f_neg])]
#   # 4. if by any chance not enough one byte letters are present
#   # annoy me immediately
#   if(length(oneByteLetter) < nrow(mods)){
#     stop("Somebody broke it. Cannot handle that many different ",
#          "modifications.",
#          call. = FALSE)
#   }
#   # 5. exchange the letters, which are to long, from the available pool of one
#   # byte letters
#   mods$oneByteLetter[f] <- oneByteLetter[seq_len(length(f))]
#   mods
# }
# 
# # convert oneByteLetter back to oneByteInteger
# 
# .convert_oneByteLetters_to_oneByteInteger <- function(mods){
#   mods$oneByteInteger <-
#     as.integer(unlist(lapply(mods$oneByteLetter,charToRaw)))
#   mods$oneByteLetter <- NULL
#   mods
# }
# 
# MOD_DNA_BASE_CODES <- .add_oneByteLetters_to_moficiation_codes(
#   DNAmods,
#   Biostrings:::DNA_BASE_CODES,
#   Modstrings:::additional_base_codes)
# MOD_RNA_BASE_CODES <- .add_oneByteLetters_to_moficiation_codes(
#   RNAmods[!(RNAmods$abbrev %in% c("",
#                                   names(c(Biostrings:::RNA_BASE_CODES,
#                                           Modstrings:::additional_base_codes)))),],
#   Biostrings:::RNA_BASE_CODES,
#   Modstrings:::additional_base_codes)
# MOD_DNA_BASE_CODES <-
#   .convert_oneByteLetters_to_oneByteInteger(MOD_DNA_BASE_CODES)
# MOD_RNA_BASE_CODES <-
#   .convert_oneByteLetters_to_oneByteInteger(MOD_RNA_BASE_CODES)
# 
# # write result out
# .write_to_tab(MOD_DNA_BASE_CODES[,c("name","short_name","nc","orig_base","abbrev","value","oneByteInteger")],"inst/extdata/Mod_DNA_codes.txt")
# .write_to_tab(MOD_RNA_BASE_CODES[,c("name","short_name","nc","orig_base","abbrev","value","oneByteInteger")],"inst/extdata/Mod_RNA_codes.txt")
