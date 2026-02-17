# ===== Section donnees =====
.data 
    grille:     .space 100 #Grille de char de 10x10 soit 100 octet
    strNbCoup:	.asciiz "Le nombre de tir est de "
    
# ===== Section code =====  
.text

# ----- Main ----- 
main:
    jal initPartie
    jal displayGrille
    jal simulationJeu
    #j'ai retire jal displayGrille car la traque affiche deja la grille finale en affichant la grille à chaque tir
    j   exit 

# ----- Fonctions -----

# ----- Fonction initPartie -----
# Objectif : Génère une nouvelle partie à chaque appel
# Registres utilises : $a0, $a1

initPartie:
    add     $sp, $sp, -4        # Sauvegarde de la reference du dernier jump
    sw      $ra, 0($sp)

    jal initGrille
    li  $a0, 5
    li  $a1, 65 # 'A' pour Aircraft Carrier (Porte-Avion)
    jal setShip
    li  $a0, 4  
    li  $a1, 66 # 'B' pour Battleship (Cuirassé)
    jal setShip
    li  $a0, 3
    li  $a1, 67 # 'C' pour Cruiser (Croiseur)
    jal setShip
    li  $a0, 3
    li  $a1, 83 # 'S' pour Submarine (Sous-marin)
    jal setShip
    li  $a0, 2
    li  $a1, 68 # 'D' pour Destroyer (Torpilleur)
    jal setShip

    lw      $ra, 0($sp)                 # On recharge la reference 
    add     $sp, $sp, 4                 # du dernier jump
    jr $ra

# ----- Fonction initGrille -----
# Objectif : Charge la grille avec '.' (Case vide)
# Registres utilises : $t[0-3]

initGrille:
    la      $t0, grille     # Chargement de l'adresse de la grille
    li      $t1, 0          # Initialisation du compteur de boucle dans $t1
    li      $t3, 46         # Charge la valeur ASCII de '.'
    boucle_initGrille:
        bge     $t1, 100, end_initGrille # Si $t1 est plus grand ou egal a 100 alors branchement a end_boucle_initGrille
            add     $t2, $t0, $t1   # $t0 + $t1 -> $t2 ($t0 l'adresse du tableau et $t1 la position dans le tableau)
            sb		$t3, 0($t2)		# On place la valeur de $t3 à l'adresse contenue dans $t2
            addi    $t1, $t1, 1     # $t1 += 1 (On augemente le compteur)
        j boucle_initGrille
    end_initGrille:
        jr $ra

# ----- Fonction displayGrille -----
# Objectif : Affiche la grille avec les indicateur de coordonnées
# Registres utilises : $t[0-3], $v0, $a[0-1]

displayGrille:
    add     $sp, $sp, -4        # Sauvegarde de la reference du dernier jump
    sw      $ra, 0($sp)
    jal displayLettres
    la      $t0, grille     #Charge l'adresse de la grille dans $t0
    li      $t1, 0          #Initialisation du compteur de boucle dans $t1
    
    boucle_displayGrille:
        bge     $t1, 100, end_displayGrille     # Si $t1 est plus grand ou egal a 100 alors branchement a end_displayGrille
        
            move $a0, $t1	#Recuperation du rang du tab pour les appel systeme dans $a0
            li $a1, 10		#Charge 10 dans $a1
            jal getModulo	#Appel de getModulo avec rang du tab modulo 10 ($a0 mod $a1)
            bne $v0 0 ifNotZero	#Si le resultat est different de 0 on saute les instruction jusqu'a ifNotZero car ce n'est pas une nouvelle ligne
            
            #Si nouvelle ligne
            jal addNewLine	#Fonction de saut de Ligne
            move $a1, $v1	#Recuperation du quotient du modulo de $v1 dans $a1 pour l'appel de addLineCount
            jal addLineCount	#Appel de addLineCount
            
            ifNotZero:
            	add     $t2, $t0, $t1           # $t0 + $t1 -> $t2 ($t0 l'adresse du tableau et $t1 la position dans le tableau)
            	lb      $a0, ($t2)              # load byte at $t2(adress) in $a0
            	li      $v0, 11                 # code pour l'affichage d'un caractere (char)
            	syscall
	    
            	addi    $t1, $t1, 1            # $t1 += 1;
        	j boucle_displayGrille
        	
    end_displayGrille:
        jal     addNewLine
        lw      $ra, 0($sp)                 # On recharge la reference 
        add     $sp, $sp, 4                 # du dernier jump
    	jr $ra

# ----- Fonction displayLettres -----
# Objectif : afficher les lettres de A à J
# Regitres utilises : $t0, $v0, $a0

displayLettres:
 
    li $v0, 11                                # -- On met 11 dans $vO | Code pour afficher un caractere  
    li $a0, 32                                # -- On met 32 dans $a0 | Code ASCII pour un espace
    syscall                                   # -- On effectue un appel systeme pour afficher le caractere dans $a0
 
    li $v0, 11                                # -- On met 11 dans $vO | Code pour afficher un caractere  
    li $a0, 32                                # -- On met 32 dans $a0 | Code ASCII pour un espace
    syscall                                   # -- On effectue un appel systeme pour afficher le caractere dans $a0

    li $t0, 65                                # -- On met 65 dans $t0 | Code ASCII de A

boucleAffichage:

    move $a0, $t0                             # -- On copie le code de la lettre dans $a0 pour l'afficher
    li $v0, 11                                # -- Code service pour afficher un caractere
    syscall                                   # -- On affiche la lettre

    addi $t0, $t0, 1                          # -- On incremente de 1 pour passer a la lettre suivante
    ble $t0, 74, boucleAffichage              # -- Tant que $t0 <= 74 qui est le code ASCII de J, on continue

    jr $ra                                    # -- Retour a� l'appelant


# ----- Fonction addNewLine -----  
# Objectif : fait un retour a la ligne a l'ecran
# Registres utilises : $v0, $a0

addNewLine:
    li      $v0, 11         # Chargement appel systeme 11 (Affichage d'un char)
    li      $a0, 10         # Chargement chaine à afficher -> '\n'
    syscall
    jr      $ra             # Retour à la fonction précendente

# ----- Fonction addLineCount -----
# Objectif : affiche le numero de la ligne
# Registres utilises : $v0, $a0, $a1
# Paramètre : $a1 (Ligne en cours : res du modulo + 1)

addLineCount:
	beq $a1, 9 if10		#ATTENTION DECALAGE 10EME LIGNE = 9 ET NON 10
				#Pas de code ASCII pour 10 donc si ligne 10 alors saut vers if10 sinon calcul du caractere ASCII a afficher
				
	move $a0, $a1		#Comme le numero de la ligne est dans $a1 on le met dans $a0 pour faire une addi
	addi $a0, $a0, 49	#Ajout du num de la ligne au code ASCII de 1
    	li   $v0, 11		#Appel system pour afficher le caractere
    	syscall
    	
    	li $v0, 11		# -- On met 11 dans $vO | Code pour afficher un caractere  
    	li $a0, 32		# -- On met 32 dans $a0 | Code ASCII pour un espace
    	syscall			# -- On effectue un appel systeme pour afficher le caractere dans $a0
    	
	jr $ra			#retour a l'adresse dans $ra avant if10 car la condition n'est pas remplie
	
	if10:			#si on est a la ligne 10
		li $a0, 49	#Code ASCII de 1
		li $v0, 11	#Appel system pour afficher le caractere
		syscall
		
		li $a0, 48	#Code ASCII de 0
		li $v0, 11	#Appel system pour afficher le caractere
		syscall
		jr $ra		#retour a l'adresse dans $r
		
		
	
# ----- Fonction getModulo ----- 
# Objectif : Fait le modulo (a mod b)
#   $a0 represente le nombre a (doit etre positif)
#   $a1 represente le nombre b (doit etre positif)
# Resultat (reste) dans : $v0
# Resultat (quotient) dans : $v1
# Registres utilises : $a0 et $a1

getModulo: 
    li $v1, 0
    sub     $sp, $sp, 4
    sw      $ra, 0($sp)
    boucle_getModulo:
        blt $a0, $a1, end_getModulo
        addi $v1, $v1, 1
        sub $a0, $a0, $a1
        j boucle_getModulo
    end_getModulo:
    move    $v0, $a0
    lw      $ra, 0($sp)
    add     $sp, $sp, 4
    jr $ra

# ----- Fonction getAleatoire ----- 
# Objectif : Génère un nombre aléatoire de 0 à n-1
#   $a1 represente la valeur max-1
# Resultat dans : $a0
# Registres utilises : $a0, $a1, $v0

getAleatoire:
    li $v0, 42
    syscall
    jr $ra

# ----- Fontion setShip -----
# Objectif : place un bateau de taille donné.
#   $a0 represente la taille en nombre de case du bateau à placer
#   $a1 represente le caraètre pour représenter le bateau
# Registres utilises : $a0, $a1, $s[0-4], $t[0-4]

setShip:
    sub     $sp, $sp, 4
    sw      $ra, 0($sp)     #On sauvegarde l'adresse de retour

    move 	$s0, $a0		# On recopie la taille dans $s0
    move    $s4, $a1        # On recopie le caractere du bateau
    try_setShip:
        #Choix de l'axe (horizontale ou verticale)
        li      $a1, 2          # Définition de la borne surpérieur (Resultat possbile : 0 ou 1)
        jal getAleatoire        # Saut pour obtenir une valeur aléatoire
        move 	$s1, $a0		# On copie le résultat dans $s1
        # Placement en fonction de l'axe
        beq     $s1, 1, placeVerticale  # Si la valuer est 1 alors le bateau sera placer verticalement
        j       placeHorizontale        # Si la valuer est 0 alors le bateau sera placer horizontalement

    end_setShip:
        lw      $ra, 0($sp)
        add     $sp, $sp, 4     # On rétablie l'adresse de retour
    jr $ra
        
# ----- Fontion placeHorizontale -----
# Objectif : place aléatoirement un bateau de manière horizontale.
#   Prends les paramètres de setShip
# Registres utilises : $v0, $a0, $a1, $s[0-4], $t[0-4]

placeHorizontale:	
    	recherchePlaceHorizontale:
    		li $a1, 10			#charge 10 pour un nb entre 0 et 9
    		sub $a1, $a1, $s0		#Pour que le bateau ne sorte pas du tableau je soustrais la taille du bateau
		jal getAleatoire		#Recuperation d'une possible colonne
		move $s3, $a0			#On la range dans s3
		li $a1, 10			#charge 10 pour un nb entre 0 et 9
		jal getAleatoire		#Recuperation d'une possible ligne
		move $s2, $a0			#On la range dans s2
		jal verifPlaceHorizontale	#verification de la place
	
	li $t0, 0			#Initialisation du compteur de boucle dans $t0
	la $t1, grille			#Chargement de l'adresse de la grille
	add $t1, $t1, $t2		#Addition pour se decaler jusqu'a l'adresse ou placer le bateau
	bouclePlacementHorizontale:
		sb $s4, 0($t1)		#On remplace l'ASCII du point par celui de la lettre
		addi $t1, $t1, 1	#on se decale vers la droite
		addi $t0, $t0, 1	#on incremente le compteur
		bne $t0, $s0, bouclePlacementHorizontale	#Saut de la boucle tant qu'on a pas placer chaque lettre
        j end_setShip			#saut vers l'instruction juste apres l'appel de placeHorizontale
	
	
	
	
	
    

# ----- Fontion verifPlaceHorizontale -----
# Objectif : verifie si le placement (horizontale) est possible.
#   $s0 contient la taille du navire
#   $s2 contient la ligne 
#   $s3 contient la colonne
# Retourne 0 si placement ok, 1 sinon
# Registres utilises : $v0, $t[0-4], $s0, $s2, $s3

verifPlaceHorizontale:
	li $t0, 0		#compteur pour la boucle
	mul $t2, $s2, 10	#multiplie par 10 car la ligne au point X10
	add $t2, $t2, $s3	#Y ajoute la colonne pour avoir le num du point
	la $t1, grille		#t1 contient l'adresse de la grille
	add $t1, $t1, $t2	#On la decale vers le possible emplacement
	
	boucleVerifPlacementHorizontale:
		lb $t4, 0($t1)			#On charge la valeur a cet emplacement
		bne $t4, 46, falseHorizontale	#saut si la place est deja occupe
		
		addi $t0, $t0, 1	#incrementation du compteur
		addi $t1, $t1, 1	#incrementation de l'adresse
		bne $t0, $s0, boucleVerifPlacementHorizontale
        	
		li $v0, 0	#On charge 0 dans v0 pour confirmer que la place convient
		jr $ra
	
	falseHorizontale:       	
		li $v0, 1	#On charge 01 dans v0 pour confirmer que la place ne convient pas
		j try_setShip


# ----- Fontion placeVerticale -----
# Objectif : place aléatoirement un bateau de manière verticale.
#   Prends les paramètres de setShip
# Registres utilises : $v0, $a0, $a1, $s[0-4], $t[0-4]

placeVerticale: 	
    	recherchePlaceVerticale:
    		li $a1, 99
    		mul $t0, $s0, 10		#A la verticale, chaque point est espace de 10
    		sub $a1, $a1, $t0		#Pour que le bateau ne sorte pas du tableau je soustrais la taille du bateau
		jal getAleatoire		#Recuperation d'une possible place pour le bateau avec comme premier point $a0
		jal verifPlaceVerticale		#verification de la place
	
	li $t0, 0	 	#Initialisation du compteur de boucle dans $t0
	la $t1, grille		#Chargement de l'adresse de la grille
	add $a0, $a0, $t1	#Addition pour se decaler jusqu'a l'adresse ou placer le bateau
	bouclePlacementVerticale:
		sb $s4, 0($a0)		#On remplace l'ASCII du point par celui de la lettre
		addi $a0, $a0, 10	#on se decale en dessous
		addi $t0, $t0, 1	#on incremente le compteur
		bne $t0, $s0, bouclePlacementVerticale		#On boucle jusqu'a avoir mis toutes les lettres
		
        j end_setShip

# ----- Fontion verifPlaceVerticale -----
# Objectif : verifie si le placement (verticale) est possible.
#   $s0 contient la taille du navire
#   $s2 contient la ligne 
#   $s3 contient la colonne
# Retourne 0 si placement ok, 1 sinon
# Registres utilises : $v0, $t[0-4], $s0, $s2, $s3

verifPlaceVerticale:
	li $t0, 0		#compteur pour la boucle
	la $t1, grille		#t1 contient l'adresse de la grille
	add $t1, $t1, $a0	#On la decale vers le possible emplacement
	
	boucleVerifPlacementVerticale:
		lb $t4, ($t1)
		bne $t4, 46, falseVerticale	#saut si la place est deja occup�
		addi $t0, $t0, 1	#incrementation du compteur
		addi $t1, $t1, 10	#incrementation de l'adresse
		bne $t0, $s0, boucleVerifPlacementVerticale
        	
		li $v0, 0		#On charge 0 dans v0 pour confirmer que la place convient
		jr $ra
		
		falseVerticale:       	
		li $v0, 1		#On charge 0 dans v0 pour confirmer que la place ne convient pas
		j try_setShip

# ----- Fonction simulationJeu -----
# Objectif : Simule une partie avec une grille déjà généré.
# Registres utilises : $s[0-3]

simulationJeu:
	sub     $sp, $sp, 4
    	sw      $ra, 0($sp)     #On sauvegarde l'adresse de retour
    
	li $s0, 0	#nb_coups
	li $s1, 0	#nb_coups_but
	whileNb_coups_but:
		li $a1, 100				#On charge 100 dans a1 pour un nombre entre 0 et 99 compris
		jal getAleatoire			#Appel de getAleatoire avec a0 l'endroit ou on vas peut etre tirer
		move $s3, $a0				#Copie la valeur de a0 vers s3
		la $s2, grille				#On charge la grille
		add $s2, $s3, $s2			#on se decale jusqu'au point
		jal traque				#appel de traque
		bne $s1, 17, whileNb_coups_but		#boucle tant que tout les bateau ont pas ete coule
		
	la $a0, strNbCoup	#charge l'adresse du str
	li $v0, 4		#syscall 4 pour afficher un str
	syscall
	
	move $a0, $s0		#charge le nb de tirs
	li $v0, 1		#syscall pour afficher un int
	syscall
	lw      $ra, 0($sp)
        add     $sp, $sp, 4     # On rétablie l'adresse de retour
        jr $ra


# ----- Fontion traque -----     
# Objectif : Vérifie la présence d'un navire et le traque de manière récursive
# Registres utilises : $t[8-9], $s[0-3]

traque:
	sub     $sp, $sp, 8
    	sw      $ra, 0($sp)     	#On sauvegarde l'adresse de retour
    	sw      $s3, 4($sp)		#On sauvergarde a0 dans la pile pour la recuperer apres les appels recursif
    	
    	
	lb $t8, 0($s2)			#On charge la valeur ou l'on souhaite tirer pour verifier si on a pas deja tirer dessus
	beq $t8, 126, finTraque		#On verifie si il s'agit d'un ~ si c'est le cas saut vers pasDroite qui est le dernier label avant le jr
	beq $t8, 88, finTraque		#On verifie si il s'agit d'un X si c'est le cas saut vers pasDroite qui est le dernier label avant le jr
	
	addi $s0, $s0, 1		#Si on a passe les verif alors on peut tirer et ajouter 1 au nombre de tir
	
	bne $t8, 46, toucher		#Si la case contient autre chose qu'un point alors on a toucher donc saut vers toucher

	li $t8, 126			#SINON on charge l'ASCII du ~ pour un tir manque
	sb $t8, 0($s2)			#Puis on le sauvegarde a l'adresse ou l'on vient de tirer
	jal displayGrille
	
	j finTraque			#Saut vers finTraque qui est le dernier label avant le jr
	
	toucher:
		addi $s1, $s1, 1	#On incremente le compteur de touche
		li $t8, 88		#on charge l'ASCII du X pour un tir reussi
		sb $t8, 0($s2)		#Puis on le sauvegarde a l'adresse ou l'on vient de tirer
		jal displayGrille
		
		ble $s3, 9, pasDessus	#Si on est a la ligne 1 on ne peut pas tirer au dessus donc verif
		subi $s2, $s2, 10	#On se decale au dessus
		subi $s3, $s3, 10
		jal traque		#Et on essaie de tirer au dessus
		
		la $s2, grille		#une fois fais on recharge l'adresse d'origine pour le retour
		lw $s3, 4($sp)		#une fois fais on recharge l'index d'origine
		add $s2, $s3, $s2
		
		pasDessus:
			bge  $s3, 90, pasDessous	#Si on est a la ligne 10 on ne peut pas tirer en dessous donc verif
			addi $s2, $s2, 10		#On se decale en dessous
			addi $s3, $s3, 10
			jal traque			#Et on essaie de tirer en dessous
			
			la $s2, grille			#une fois fais on recharge l'adresse d'origine pour le retour
			lw $s3, 4($sp)			#une fois fais on recharge l'index d'origine
			add $s2, $s3, $s2
			
			pasDessous:
				beq  $s3, 0, pasGauche		#Si on est au premier point on ne peut pas tirer a gauche donc verif
				subi $s2, $s2, 1		#On se decale a gauche
				subi $s3, $s3, 1
				jal traque			#Et on essaie de tirer a gauche
		
				la $s2, grille			#une fois fais on recharge l'adresse d'origine pour le retour
				lw $s3, 4($sp)			#une fois fais on recharge l'index d'origine
				add $s2, $s3, $s2
				
				pasGauche:
					beq  $s3, 99, finTraque		#Si on est au dernier point on ne peut pas tirer a droite donc verif
					addi $s2, $s2, 1		#On se decale a droite
					addi $s3, $s3, 1
					jal traque			#Et on essaie de tirer a droite
		
					la $s2, grille			#une fois fais on recharge l'adresse d'origine pour le retour
					lw $s3, 4($sp)			#une fois fais on recharge l'index d'origine
					add $s2, $s3, $s2
					
					finTraque:
					
		lw $s3, 4($sp)		#On recharge l'index d'origine avant l'appel recursif
		lw      $ra, 0($sp)
        	add     $sp, $sp, 8     # On retablie l'adresse de retour
        	jr $ra

exit: 
    li $v0, 10  #Chargement appel systeme 10 (Sortie)
    syscall
