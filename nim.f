c     NIM   Joseph Green  7/31/64   corr. 4/6/65
c     Harvard School of Public Health
c     Type as a two-digit number the row and the number of counters
c     Switch 2 on, 1620 wins     3 on, 1620 starts     4 on, human retypes
      dimension irow(4),icol(3),mat(4,3)
  689 irow(1)=1
      irow(2)=3
      irow(3)=5
      irow(4)=7
      ir=0
      isum=0
      do 305 i=1,4
  305 mat(i,3)=1
      mat(1,1)=0
      mat(1,2)=0
      mat(3,2)=0
      mat(2,1)=0
      mat(2,2)=1
      mat(4,2)=1
      mat(4,1)=1
      mat(3,1)=1
      print 246
  246 format (///5hjouez)
      pause
  407 jt=1
      ip=1
      if (sense switch 3) 402,83
   83 accept 2,ir,isum
      if (sense switch 2) 225,617
  617 if (ir-4) 502,502,503
  502 if (ir) 503,503,504
  504 if (irow(ir)-isum) 503,505,505
  505 if (isum) 503,503,506
  503 print 1505
 1505 format (20x, 7hcomment)
      goto 83
  506 icol(1)=0
      icol(2)=0
      icol(3)=0
      if (sense switch 4) 83,409
    2 format (i1,i1)
  409 kt=1
   61 if (irow(ir)-1) 204,205,51
  205 ip=ip-1
  204 jt=jt-1
   51 irow(ir)=irow(ir)-isum
      if (irow(ir)-1) 206,207,210
  207 ip=ip+1
  206 jt=jt+1
  210 m=irow(ir)+1
      goto (3,3,3,3,4,4,4,4),m
    3 mat(ir,1)=0
      goto 5
    4 mat(ir,1)=1
    5 goto (6,6,7,7,6,6,7,7),m
    6 mat(ir,2)=0
      goto 8
    7 mat (ir,2)=1
    8 goto (9,10,9,10,9,10,9,10),m
    9 mat(ir,3)=0
      goto 11
   10 mat(ir,3)=1
   11 goto (12,13),kt
   12 ia=1
  208 if (jt-3) 417,211,418
  417 ib=1
      ic=1
      if (10*jt+ip-41) 415,416,415
  416 print 425
  425 format (5hclunk)
      goto 82
  415 do 91 j=1,4
      ia=ia+mat(j,1)
      ib=ib+mat(j,2)
   91 ic=ic+mat(j,3)
      goto (101,25,101),ia
   25 icol(1)=1
  101 goto (102,26,102,26),ib
   26 icol(2)=1
  102 goto (30,21,30,21,30),ic
   21 icol(3)=1
   30 if (icol(1)) 31,32,31
   31 if (mat(4,1)) 34,33,34
   34 ir=4
      goto 45
   33 ir=3
      goto 45
   32 if (icol(2)) 437,37,437
   37 if (icol(3)) 36,402,36
  437 if (mat(4,2)) 34,38,34
  402 isum=1
      if (irow(4)) 403,403,404
  403 if (irow(3)) 405,405,406
  404 ir=4
      goto 501
  406 ir=3
      goto 501
  405 ir=2
  501 kt=2
      goto 61
   38 if (mat(3,2)) 33,39,33
   39 ir=2
      goto 45
   36 if (mat(4,3)) 34,40,34
   40 if (mat(3,3)) 33,41,33
   41 if (mat(2,3)) 39,42,39
   42 ir=1
   45 isum=icol(1)*4+(icol(2)*(4*mat(ir,2)-2))+(icol(3)*(2*mat(ir,3)-1))
      kt=2
      goto 61
   13 print 54,ir,isum
   54 format (i2,2x,i2)
      goto 83
  211 if (irow(1)-1) 213,213,214
  213 if (irow(2)-1) 215,215,216
  215 if (irow(3)-1) 217,217,218
  214 ir=1
      goto 219
  216 ir=2
      goto 219
  218 ir=3
      goto 219
  217 ir=4
  219 in=ip+1
      goto (221,220,221,220),in
  220 isum=irow(ir)
      irow(ir)=0
      goto 224
  221 isum=irow(ir)-1
      irow(ir)=1
      ip=ip+1
  224 print 54,ir,isum
      if (ip-1) 225,225,227
  225 print 231
  231 format (4hhsph)
      goto 82
  227 accept 2,ir,isum
      if (sense switch 2) 225,621
  621 if (sense switch 4) 227,408
  408 if (ir-4) 631,631,639
  631 if (ir) 639,639,632
  632 if (isum-1) 639,633,639
  633 if (irow(ir)-1) 639,634,639
  639 print 1505
      goto 227
  634 irow(ir)=0
  683 if (irow(1)) 241,241,242
  241 if (irow(2)) 243,243,244
  242 ir=1
      goto 250
  244 ir=2
      goto 250
  243 ir=3
  250 isum=1
      print 54,ir,isum
      print 231
   82 pause
      goto 689
  418 goto (417,683,417,417),ip
      end
