/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison implementation for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* C LALR(1) parser skeleton written by Richard Stallman, by
   simplifying the original so-called "semantic" parser.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

/* All symbols defined below should begin with yy or YY, to avoid
   infringing on user name space.  This should be done even for local
   variables, as they might otherwise be expanded by user macros.
   There are some unavoidable exceptions within include files to
   define necessary library symbols; they are noted "INFRINGES ON
   USER NAME SPACE" below.  */

/* Identify Bison output, and Bison version.  */
#define YYBISON 30802

/* Bison version string.  */
#define YYBISON_VERSION "3.8.2"

/* Skeleton name.  */
#define YYSKELETON_NAME "yacc.c"

/* Pure parsers.  */
#define YYPURE 0

/* Push parsers.  */
#define YYPUSH 0

/* Pull parsers.  */
#define YYPULL 1




/* First part of user prologue.  */
#line 2 "P1.y"

    #include <bits/stdc++.h>
    using namespace std;
    #include "P1.tab.h"
    void yyerror(const char*); 
    int yylex(void);
    int arg_counter=0;
    int line_counter =0 ; 
    int macro_time=0;  
    unordered_map<string,string>m_expression,m_statement;
    unordered_map<string,unordered_map<string,string>>m_arguments;
    string curMacro;
    
    vector<string> arg_handler(string s)
    {
        // cout<<1232<<" "<<s<<endl;
        vector<string>v_arguments;
        int n = s.length();
        char c =',';
        s+=c;
        // cout<<s<<endl;

        string adder;
        for(int i=0;i<=n;i++)
        {
            if(s[i]==',')
            {
                v_arguments.push_back(adder);
                // cout<<adder<<endl;
                adder="";
            }
            else adder+=s[i];
        }



        return v_arguments;
    }


#line 112 "P1.tab.c"

# ifndef YY_CAST
#  ifdef __cplusplus
#   define YY_CAST(Type, Val) static_cast<Type> (Val)
#   define YY_REINTERPRET_CAST(Type, Val) reinterpret_cast<Type> (Val)
#  else
#   define YY_CAST(Type, Val) ((Type) (Val))
#   define YY_REINTERPRET_CAST(Type, Val) ((Type) (Val))
#  endif
# endif
# ifndef YY_NULLPTR
#  if defined __cplusplus
#   if 201103L <= __cplusplus
#    define YY_NULLPTR nullptr
#   else
#    define YY_NULLPTR 0
#   endif
#  else
#   define YY_NULLPTR ((void*)0)
#  endif
# endif

#include "P1.tab.h"
/* Symbol kind.  */
enum yysymbol_kind_t
{
  YYSYMBOL_YYEMPTY = -2,
  YYSYMBOL_YYEOF = 0,                      /* "end of file"  */
  YYSYMBOL_YYerror = 1,                    /* error  */
  YYSYMBOL_YYUNDEF = 2,                    /* "invalid token"  */
  YYSYMBOL_IMPORT = 3,                     /* IMPORT  */
  YYSYMBOL_FUNCTION_IMPORT = 4,            /* FUNCTION_IMPORT  */
  YYSYMBOL_CLASS = 5,                      /* CLASS  */
  YYSYMBOL_PUBLIC = 6,                     /* PUBLIC  */
  YYSYMBOL_STATIC = 7,                     /* STATIC  */
  YYSYMBOL_VOID = 8,                       /* VOID  */
  YYSYMBOL_MAIN = 9,                       /* MAIN  */
  YYSYMBOL_STRING = 10,                    /* STRING  */
  YYSYMBOL_PRINTLN = 11,                   /* PRINTLN  */
  YYSYMBOL_EXTENDS = 12,                   /* EXTENDS  */
  YYSYMBOL_INT = 13,                       /* INT  */
  YYSYMBOL_BOOLEAN = 14,                   /* BOOLEAN  */
  YYSYMBOL_RETURN = 15,                    /* RETURN  */
  YYSYMBOL_IF = 16,                        /* IF  */
  YYSYMBOL_ELSE = 17,                      /* ELSE  */
  YYSYMBOL_WHILE = 18,                     /* WHILE  */
  YYSYMBOL_LENGTH = 19,                    /* LENGTH  */
  YYSYMBOL_TRUE = 20,                      /* TRUE  */
  YYSYMBOL_FALSE = 21,                     /* FALSE  */
  YYSYMBOL_THIS = 22,                      /* THIS  */
  YYSYMBOL_NEW = 23,                       /* NEW  */
  YYSYMBOL_DEFINE = 24,                    /* DEFINE  */
  YYSYMBOL_FUNCTION = 25,                  /* FUNCTION  */
  YYSYMBOL_AND = 26,                       /* AND  */
  YYSYMBOL_OR = 27,                        /* OR  */
  YYSYMBOL_NEQ = 28,                       /* NEQ  */
  YYSYMBOL_LEQ = 29,                       /* LEQ  */
  YYSYMBOL_ARROW = 30,                     /* ARROW  */
  YYSYMBOL_LT = 31,                        /* LT  */
  YYSYMBOL_GT = 32,                        /* GT  */
  YYSYMBOL_NOT = 33,                       /* NOT  */
  YYSYMBOL_LBRACKET = 34,                  /* LBRACKET  */
  YYSYMBOL_RBRACKET = 35,                  /* RBRACKET  */
  YYSYMBOL_DOT = 36,                       /* DOT  */
  YYSYMBOL_PLUS = 37,                      /* PLUS  */
  YYSYMBOL_MINUS = 38,                     /* MINUS  */
  YYSYMBOL_MULT = 39,                      /* MULT  */
  YYSYMBOL_DIV = 40,                       /* DIV  */
  YYSYMBOL_ASSIGN = 41,                    /* ASSIGN  */
  YYSYMBOL_LPAREN = 42,                    /* LPAREN  */
  YYSYMBOL_RPAREN = 43,                    /* RPAREN  */
  YYSYMBOL_LBRACE = 44,                    /* LBRACE  */
  YYSYMBOL_RBRACE = 45,                    /* RBRACE  */
  YYSYMBOL_SEMICOLON = 46,                 /* SEMICOLON  */
  YYSYMBOL_COMMA = 47,                     /* COMMA  */
  YYSYMBOL_NUM = 48,                       /* NUM  */
  YYSYMBOL_ID = 49,                        /* ID  */
  YYSYMBOL_YYACCEPT = 50,                  /* $accept  */
  YYSYMBOL_Goal = 51,                      /* Goal  */
  YYSYMBOL_ImportFunction = 52,            /* ImportFunction  */
  YYSYMBOL_MacroDefinitions = 53,          /* MacroDefinitions  */
  YYSYMBOL_MainClass = 54,                 /* MainClass  */
  YYSYMBOL_TypeDeclarations = 55,          /* TypeDeclarations  */
  YYSYMBOL_TypeDeclaration = 56,           /* TypeDeclaration  */
  YYSYMBOL_MethodDeclarations = 57,        /* MethodDeclarations  */
  YYSYMBOL_MethodDeclaration = 58,         /* MethodDeclaration  */
  YYSYMBOL_AGRUMENTS = 59,                 /* AGRUMENTS  */
  YYSYMBOL_Type = 60,                      /* Type  */
  YYSYMBOL_TypeIdentifiers = 61,           /* TypeIdentifiers  */
  YYSYMBOL_Statements = 62,                /* Statements  */
  YYSYMBOL_Statement = 63,                 /* Statement  */
  YYSYMBOL_Expressions = 64,               /* Expressions  */
  YYSYMBOL_Expression = 65,                /* Expression  */
  YYSYMBOL_PrimaryExpression = 66,         /* PrimaryExpression  */
  YYSYMBOL_Macro = 67,                     /* Macro  */
  YYSYMBOL_68_1 = 68,                      /* $@1  */
  YYSYMBOL_MacroDefinition = 69,           /* MacroDefinition  */
  YYSYMBOL_MacroDefStatement = 70,         /* MacroDefStatement  */
  YYSYMBOL_MacroDefExpression = 71,        /* MacroDefExpression  */
  YYSYMBOL_Identifiers = 72                /* Identifiers  */
};
typedef enum yysymbol_kind_t yysymbol_kind_t;




#ifdef short
# undef short
#endif

/* On compilers that do not define __PTRDIFF_MAX__ etc., make sure
   <limits.h> and (if available) <stdint.h> are included
   so that the code can choose integer types of a good width.  */

#ifndef __PTRDIFF_MAX__
# include <limits.h> /* INFRINGES ON USER NAME SPACE */
# if defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stdint.h> /* INFRINGES ON USER NAME SPACE */
#  define YY_STDINT_H
# endif
#endif

/* Narrow types that promote to a signed type and that can represent a
   signed or unsigned integer of at least N bits.  In tables they can
   save space and decrease cache pressure.  Promoting to a signed type
   helps avoid bugs in integer arithmetic.  */

#ifdef __INT_LEAST8_MAX__
typedef __INT_LEAST8_TYPE__ yytype_int8;
#elif defined YY_STDINT_H
typedef int_least8_t yytype_int8;
#else
typedef signed char yytype_int8;
#endif

#ifdef __INT_LEAST16_MAX__
typedef __INT_LEAST16_TYPE__ yytype_int16;
#elif defined YY_STDINT_H
typedef int_least16_t yytype_int16;
#else
typedef short yytype_int16;
#endif

/* Work around bug in HP-UX 11.23, which defines these macros
   incorrectly for preprocessor constants.  This workaround can likely
   be removed in 2023, as HPE has promised support for HP-UX 11.23
   (aka HP-UX 11i v2) only through the end of 2022; see Table 2 of
   <https://h20195.www2.hpe.com/V2/getpdf.aspx/4AA4-7673ENW.pdf>.  */
#ifdef __hpux
# undef UINT_LEAST8_MAX
# undef UINT_LEAST16_MAX
# define UINT_LEAST8_MAX 255
# define UINT_LEAST16_MAX 65535
#endif

#if defined __UINT_LEAST8_MAX__ && __UINT_LEAST8_MAX__ <= __INT_MAX__
typedef __UINT_LEAST8_TYPE__ yytype_uint8;
#elif (!defined __UINT_LEAST8_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST8_MAX <= INT_MAX)
typedef uint_least8_t yytype_uint8;
#elif !defined __UINT_LEAST8_MAX__ && UCHAR_MAX <= INT_MAX
typedef unsigned char yytype_uint8;
#else
typedef short yytype_uint8;
#endif

#if defined __UINT_LEAST16_MAX__ && __UINT_LEAST16_MAX__ <= __INT_MAX__
typedef __UINT_LEAST16_TYPE__ yytype_uint16;
#elif (!defined __UINT_LEAST16_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST16_MAX <= INT_MAX)
typedef uint_least16_t yytype_uint16;
#elif !defined __UINT_LEAST16_MAX__ && USHRT_MAX <= INT_MAX
typedef unsigned short yytype_uint16;
#else
typedef int yytype_uint16;
#endif

#ifndef YYPTRDIFF_T
# if defined __PTRDIFF_TYPE__ && defined __PTRDIFF_MAX__
#  define YYPTRDIFF_T __PTRDIFF_TYPE__
#  define YYPTRDIFF_MAXIMUM __PTRDIFF_MAX__
# elif defined PTRDIFF_MAX
#  ifndef ptrdiff_t
#   include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  endif
#  define YYPTRDIFF_T ptrdiff_t
#  define YYPTRDIFF_MAXIMUM PTRDIFF_MAX
# else
#  define YYPTRDIFF_T long
#  define YYPTRDIFF_MAXIMUM LONG_MAX
# endif
#endif

#ifndef YYSIZE_T
# ifdef __SIZE_TYPE__
#  define YYSIZE_T __SIZE_TYPE__
# elif defined size_t
#  define YYSIZE_T size_t
# elif defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  define YYSIZE_T size_t
# else
#  define YYSIZE_T unsigned
# endif
#endif

#define YYSIZE_MAXIMUM                                  \
  YY_CAST (YYPTRDIFF_T,                                 \
           (YYPTRDIFF_MAXIMUM < YY_CAST (YYSIZE_T, -1)  \
            ? YYPTRDIFF_MAXIMUM                         \
            : YY_CAST (YYSIZE_T, -1)))

#define YYSIZEOF(X) YY_CAST (YYPTRDIFF_T, sizeof (X))


/* Stored state numbers (used for stacks). */
typedef yytype_uint8 yy_state_t;

/* State numbers in computations.  */
typedef int yy_state_fast_t;

#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
#  if ENABLE_NLS
#   include <libintl.h> /* INFRINGES ON USER NAME SPACE */
#   define YY_(Msgid) dgettext ("bison-runtime", Msgid)
#  endif
# endif
# ifndef YY_
#  define YY_(Msgid) Msgid
# endif
#endif


#ifndef YY_ATTRIBUTE_PURE
# if defined __GNUC__ && 2 < __GNUC__ + (96 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_PURE __attribute__ ((__pure__))
# else
#  define YY_ATTRIBUTE_PURE
# endif
#endif

#ifndef YY_ATTRIBUTE_UNUSED
# if defined __GNUC__ && 2 < __GNUC__ + (7 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_UNUSED __attribute__ ((__unused__))
# else
#  define YY_ATTRIBUTE_UNUSED
# endif
#endif

/* Suppress unused-variable warnings by "using" E.  */
#if ! defined lint || defined __GNUC__
# define YY_USE(E) ((void) (E))
#else
# define YY_USE(E) /* empty */
#endif

/* Suppress an incorrect diagnostic about yylval being uninitialized.  */
#if defined __GNUC__ && ! defined __ICC && 406 <= __GNUC__ * 100 + __GNUC_MINOR__
# if __GNUC__ * 100 + __GNUC_MINOR__ < 407
#  define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN                           \
    _Pragma ("GCC diagnostic push")                                     \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")
# else
#  define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN                           \
    _Pragma ("GCC diagnostic push")                                     \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")              \
    _Pragma ("GCC diagnostic ignored \"-Wmaybe-uninitialized\"")
# endif
# define YY_IGNORE_MAYBE_UNINITIALIZED_END      \
    _Pragma ("GCC diagnostic pop")
#else
# define YY_INITIAL_VALUE(Value) Value
#endif
#ifndef YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_END
#endif
#ifndef YY_INITIAL_VALUE
# define YY_INITIAL_VALUE(Value) /* Nothing. */
#endif

#if defined __cplusplus && defined __GNUC__ && ! defined __ICC && 6 <= __GNUC__
# define YY_IGNORE_USELESS_CAST_BEGIN                          \
    _Pragma ("GCC diagnostic push")                            \
    _Pragma ("GCC diagnostic ignored \"-Wuseless-cast\"")
# define YY_IGNORE_USELESS_CAST_END            \
    _Pragma ("GCC diagnostic pop")
#endif
#ifndef YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_END
#endif


#define YY_ASSERT(E) ((void) (0 && (E)))

#if !defined yyoverflow

/* The parser invokes alloca or malloc; define the necessary symbols.  */

# ifdef YYSTACK_USE_ALLOCA
#  if YYSTACK_USE_ALLOCA
#   ifdef __GNUC__
#    define YYSTACK_ALLOC __builtin_alloca
#   elif defined __BUILTIN_VA_ARG_INCR
#    include <alloca.h> /* INFRINGES ON USER NAME SPACE */
#   elif defined _AIX
#    define YYSTACK_ALLOC __alloca
#   elif defined _MSC_VER
#    include <malloc.h> /* INFRINGES ON USER NAME SPACE */
#    define alloca _alloca
#   else
#    define YYSTACK_ALLOC alloca
#    if ! defined _ALLOCA_H && ! defined EXIT_SUCCESS
#     include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
      /* Use EXIT_SUCCESS as a witness for stdlib.h.  */
#     ifndef EXIT_SUCCESS
#      define EXIT_SUCCESS 0
#     endif
#    endif
#   endif
#  endif
# endif

# ifdef YYSTACK_ALLOC
   /* Pacify GCC's 'empty if-body' warning.  */
#  define YYSTACK_FREE(Ptr) do { /* empty */; } while (0)
#  ifndef YYSTACK_ALLOC_MAXIMUM
    /* The OS might guarantee only one guard page at the bottom of the stack,
       and a page size can be as small as 4096 bytes.  So we cannot safely
       invoke alloca (N) if N exceeds 4096.  Use a slightly smaller number
       to allow for a few compiler-allocated temporary stack slots.  */
#   define YYSTACK_ALLOC_MAXIMUM 4032 /* reasonable circa 2006 */
#  endif
# else
#  define YYSTACK_ALLOC YYMALLOC
#  define YYSTACK_FREE YYFREE
#  ifndef YYSTACK_ALLOC_MAXIMUM
#   define YYSTACK_ALLOC_MAXIMUM YYSIZE_MAXIMUM
#  endif
#  if (defined __cplusplus && ! defined EXIT_SUCCESS \
       && ! ((defined YYMALLOC || defined malloc) \
             && (defined YYFREE || defined free)))
#   include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
#   ifndef EXIT_SUCCESS
#    define EXIT_SUCCESS 0
#   endif
#  endif
#  ifndef YYMALLOC
#   define YYMALLOC malloc
#   if ! defined malloc && ! defined EXIT_SUCCESS
void *malloc (YYSIZE_T); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
#  ifndef YYFREE
#   define YYFREE free
#   if ! defined free && ! defined EXIT_SUCCESS
void free (void *); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
# endif
#endif /* !defined yyoverflow */

#if (! defined yyoverflow \
     && (! defined __cplusplus \
         || (defined YYSTYPE_IS_TRIVIAL && YYSTYPE_IS_TRIVIAL)))

/* A type that is properly aligned for any stack member.  */
union yyalloc
{
  yy_state_t yyss_alloc;
  YYSTYPE yyvs_alloc;
};

/* The size of the maximum gap between one aligned stack and the next.  */
# define YYSTACK_GAP_MAXIMUM (YYSIZEOF (union yyalloc) - 1)

/* The size of an array large to enough to hold all stacks, each with
   N elements.  */
# define YYSTACK_BYTES(N) \
     ((N) * (YYSIZEOF (yy_state_t) + YYSIZEOF (YYSTYPE)) \
      + YYSTACK_GAP_MAXIMUM)

# define YYCOPY_NEEDED 1

/* Relocate STACK from its old location to the new one.  The
   local variables YYSIZE and YYSTACKSIZE give the old and new number of
   elements in the stack, and YYPTR gives the new location of the
   stack.  Advance YYPTR to a properly aligned location for the next
   stack.  */
# define YYSTACK_RELOCATE(Stack_alloc, Stack)                           \
    do                                                                  \
      {                                                                 \
        YYPTRDIFF_T yynewbytes;                                         \
        YYCOPY (&yyptr->Stack_alloc, Stack, yysize);                    \
        Stack = &yyptr->Stack_alloc;                                    \
        yynewbytes = yystacksize * YYSIZEOF (*Stack) + YYSTACK_GAP_MAXIMUM; \
        yyptr += yynewbytes / YYSIZEOF (*yyptr);                        \
      }                                                                 \
    while (0)

#endif

#if defined YYCOPY_NEEDED && YYCOPY_NEEDED
/* Copy COUNT objects from SRC to DST.  The source and destination do
   not overlap.  */
# ifndef YYCOPY
#  if defined __GNUC__ && 1 < __GNUC__
#   define YYCOPY(Dst, Src, Count) \
      __builtin_memcpy (Dst, Src, YY_CAST (YYSIZE_T, (Count)) * sizeof (*(Src)))
#  else
#   define YYCOPY(Dst, Src, Count)              \
      do                                        \
        {                                       \
          YYPTRDIFF_T yyi;                      \
          for (yyi = 0; yyi < (Count); yyi++)   \
            (Dst)[yyi] = (Src)[yyi];            \
        }                                       \
      while (0)
#  endif
# endif
#endif /* !YYCOPY_NEEDED */

/* YYFINAL -- State number of the termination state.  */
#define YYFINAL  6
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   218

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  50
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  23
/* YYNRULES -- Number of rules.  */
#define YYNRULES  70
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  192

/* YYMAXUTOK -- Last valid token kind.  */
#define YYMAXUTOK   304


/* YYTRANSLATE(TOKEN-NUM) -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex, with out-of-bounds checking.  */
#define YYTRANSLATE(YYX)                                \
  (0 <= (YYX) && (YYX) <= YYMAXUTOK                     \
   ? YY_CAST (yysymbol_kind_t, yytranslate[YYX])        \
   : YYSYMBOL_YYUNDEF)

/* YYTRANSLATE[TOKEN-NUM] -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex.  */
static const yytype_int8 yytranslate[] =
{
       0,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     1,     2,     3,     4,
       5,     6,     7,     8,     9,    10,    11,    12,    13,    14,
      15,    16,    17,    18,    19,    20,    21,    22,    23,    24,
      25,    26,    27,    28,    29,    30,    31,    32,    33,    34,
      35,    36,    37,    38,    39,    40,    41,    42,    43,    44,
      45,    46,    47,    48,    49
};

#if YYDEBUG
/* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_int16 yyrline[] =
{
       0,    66,    66,    71,    75,    79,    80,    84,    88,    89,
      93,    94,    98,    99,   103,   107,   108,   109,   113,   114,
     115,   116,   117,   121,   122,   126,   127,   131,   132,   133,
     134,   149,   164,   165,   166,   167,   214,   215,   216,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,   234,   271,   275,   276,   277,   278,   289,   290,   291,
     292,   293,   297,   297,   302,   303,   307,   311,   318,   319,
     326
};
#endif

/** Accessing symbol of state STATE.  */
#define YY_ACCESSING_SYMBOL(State) YY_CAST (yysymbol_kind_t, yystos[State])

#if YYDEBUG || 0
/* The user-facing name of the symbol whose (internal) number is
   YYSYMBOL.  No bounds checking.  */
static const char *yysymbol_name (yysymbol_kind_t yysymbol) YY_ATTRIBUTE_UNUSED;

/* YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
   First, the terminals, then, starting at YYNTOKENS, nonterminals.  */
static const char *const yytname[] =
{
  "\"end of file\"", "error", "\"invalid token\"", "IMPORT",
  "FUNCTION_IMPORT", "CLASS", "PUBLIC", "STATIC", "VOID", "MAIN", "STRING",
  "PRINTLN", "EXTENDS", "INT", "BOOLEAN", "RETURN", "IF", "ELSE", "WHILE",
  "LENGTH", "TRUE", "FALSE", "THIS", "NEW", "DEFINE", "FUNCTION", "AND",
  "OR", "NEQ", "LEQ", "ARROW", "LT", "GT", "NOT", "LBRACKET", "RBRACKET",
  "DOT", "PLUS", "MINUS", "MULT", "DIV", "ASSIGN", "LPAREN", "RPAREN",
  "LBRACE", "RBRACE", "SEMICOLON", "COMMA", "NUM", "ID", "$accept", "Goal",
  "ImportFunction", "MacroDefinitions", "MainClass", "TypeDeclarations",
  "TypeDeclaration", "MethodDeclarations", "MethodDeclaration",
  "AGRUMENTS", "Type", "TypeIdentifiers", "Statements", "Statement",
  "Expressions", "Expression", "PrimaryExpression", "Macro", "$@1",
  "MacroDefinition", "MacroDefStatement", "MacroDefExpression",
  "Identifiers", YY_NULLPTR
};

static const char *
yysymbol_name (yysymbol_kind_t yysymbol)
{
  return yytname[yysymbol];
}
#endif

#define YYPACT_NINF (-139)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-1)

#define yytable_value_is_error(Yyn) \
  0

/* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
   STATE-NUM.  */
static const yytype_int16 yypact[] =
{
       4,     8,    32,  -139,    18,    -8,  -139,    18,    29,    31,
    -139,  -139,  -139,  -139,     3,  -139,    62,    62,    65,    39,
      33,  -139,    66,    41,    -7,    83,  -139,   -13,    43,  -139,
      84,    24,    45,    51,     1,    54,    96,  -139,  -139,  -139,
    -139,  -139,  -139,    64,  -139,    69,  -139,    -4,    53,    97,
    -139,  -139,  -139,    -3,    96,   100,  -139,    67,    68,   128,
      -5,     1,    77,    75,     1,  -139,  -139,    79,    92,    93,
      71,  -139,    15,    85,    96,  -139,   130,   130,   130,   130,
     130,     2,   130,   130,   130,   130,    88,    94,    98,  -139,
    -139,    20,    86,  -139,    -2,  -139,   111,   110,  -139,   106,
      96,    89,   113,  -139,     5,  -139,    96,  -139,  -139,  -139,
    -139,  -139,   125,  -139,   119,  -139,  -139,  -139,  -139,    96,
      96,    96,    11,    96,    96,    96,   123,  -139,   121,   129,
     124,   139,  -139,    96,  -139,    96,  -139,    96,   132,   133,
     134,  -139,   150,   144,     6,  -139,   159,     1,   149,  -139,
    -139,  -139,    16,   147,    90,    90,   153,  -139,   151,  -139,
      22,   146,   152,  -139,  -139,   181,  -139,    96,  -139,   155,
       1,  -139,   189,    90,   156,  -139,   154,   162,  -139,  -139,
      61,  -139,    96,    96,   158,   160,   161,   163,   164,  -139,
     165,  -139
};

/* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
   Performed when YYTABLE does not specify something else to do.  Zero
   means the default is an error.  */
static const yytype_int8 yydefact[] =
{
       6,     0,     0,     6,     0,     0,     1,     0,     0,     0,
       9,     5,     4,     9,     0,    62,     3,     2,     0,     0,
       0,     8,     0,    70,     0,     0,    69,     0,     0,    24,
       0,     0,     0,     0,    13,     0,     0,    26,    63,    65,
      64,    68,    24,    20,    19,     0,    21,     0,     0,     0,
      54,    55,    57,     0,     0,     0,    53,    56,     0,    49,
       0,    13,     0,     0,     0,    10,    12,     0,     0,     0,
       0,    60,    56,     0,    38,    67,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,    26,
      66,    21,     0,    25,     0,    18,     0,     0,    23,     0,
       0,     0,     0,    61,     0,    37,     0,    56,    39,    40,
      41,    42,     0,    48,     0,    43,    44,    45,    46,     0,
       0,     0,     0,     0,     0,    38,     0,    11,     0,     0,
       0,     0,    59,     0,    51,     0,    47,    38,     0,     0,
       0,    27,     0,     0,     0,    28,     0,    17,     0,    58,
      52,    36,     0,     0,     0,     0,     0,    30,     0,    22,
       0,     0,     0,    50,    29,    32,    34,     0,    35,     0,
       0,    16,     0,     0,     0,    26,     0,     0,    33,    31,
       0,    15,     0,     0,     0,     0,     0,     0,     0,    14,
       0,     7
};

/* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -139,  -139,  -139,   202,   204,   199,  -139,   157,  -139,  -139,
     -33,   171,   -86,  -138,   -92,   -36,   104,  -139,  -139,  -139,
    -139,  -139,  -139
};

/* YYDEFGOTO[NTERM-NUM].  */
static const yytype_uint8 yydefgoto[] =
{
       0,     2,     3,     4,    10,    16,    21,    47,    66,   160,
      92,    34,    60,    93,   104,   105,    59,    11,    19,    38,
      39,    40,    27
};

/* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
   positive, shift that token.  If negative, reduce the rule whose
   number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_uint8 yytable[] =
{
      58,    48,    64,   122,    64,    28,    86,     1,    43,    44,
      69,    87,     5,    88,    43,    44,   165,   166,    71,    73,
      45,   113,    86,     8,    43,    44,    45,    87,    48,    88,
      31,    97,     6,   144,    32,   178,    45,    29,    12,    89,
      90,    65,     9,   127,    91,   152,    70,    18,   134,   158,
      46,   114,   135,   135,   123,    89,   141,    74,   102,   163,
      91,   124,   125,   135,   131,   169,    36,    20,    37,   170,
      73,    22,    86,    25,    43,    44,   183,    87,    14,    88,
      15,    23,    24,   138,   139,   140,    45,   142,   143,   180,
      26,    30,    33,    35,    41,    42,    49,   150,    62,   151,
      63,    86,    67,    43,    44,    89,    87,    68,    88,    74,
      91,    75,    95,   101,   161,    45,    50,    51,    52,    53,
      50,    51,    52,    53,    96,    98,    99,   100,   103,    54,
     119,   174,   132,    54,    89,   126,   120,   176,    55,    91,
     121,   130,    55,   133,    56,    57,   184,   185,    56,    72,
      50,    51,    52,    53,    76,    77,    78,    79,   128,   129,
     136,   137,    80,    54,    81,    82,    83,    84,    85,   145,
     146,   147,   106,   148,   149,   153,   154,   155,    56,   107,
     108,   109,   110,   111,   112,   156,   115,   116,   117,   118,
     157,   159,   162,   164,   167,   171,   172,   168,   173,   175,
     177,   186,   179,   181,   182,     7,   187,   188,   189,   190,
     191,    13,    17,    61,     0,     0,     0,     0,    94
};

static const yytype_int16 yycheck[] =
{
      36,    34,     6,    89,     6,    12,    11,     3,    13,    14,
      13,    16,     4,    18,    13,    14,   154,   155,    54,    55,
      25,    19,    11,     5,    13,    14,    25,    16,    61,    18,
      43,    64,     0,   125,    47,   173,    25,    44,    46,    44,
      45,    45,    24,    45,    49,   137,    49,    44,    43,    43,
      49,    49,    47,    47,    34,    44,    45,    42,    43,    43,
      49,    41,    42,    47,   100,    43,    42,     5,    44,    47,
     106,     6,    11,     7,    13,    14,    15,    16,    49,    18,
      49,    42,    49,   119,   120,   121,    25,   123,   124,   175,
      49,     8,    49,     9,    49,    44,    42,   133,    34,   135,
      31,    11,    49,    13,    14,    44,    16,    10,    18,    42,
      49,    43,    35,    42,   147,    25,    20,    21,    22,    23,
      20,    21,    22,    23,    49,    46,    34,    34,    43,    33,
      42,   167,    43,    33,    44,    49,    42,   170,    42,    49,
      42,    35,    42,    30,    48,    49,   182,   183,    48,    49,
      20,    21,    22,    23,    26,    27,    28,    29,    47,    49,
      35,    42,    34,    33,    36,    37,    38,    39,    40,    46,
      49,    42,    42,    49,    35,    43,    43,    43,    48,    49,
      76,    77,    78,    79,    80,    35,    82,    83,    84,    85,
      46,    32,    43,    46,    41,    49,    44,    46,    17,    44,
      11,    43,    46,    49,    42,     3,    46,    46,    45,    45,
      45,     7,    13,    42,    -1,    -1,    -1,    -1,    61
};

/* YYSTOS[STATE-NUM] -- The symbol kind of the accessing symbol of
   state STATE-NUM.  */
static const yytype_int8 yystos[] =
{
       0,     3,    51,    52,    53,     4,     0,    53,     5,    24,
      54,    67,    46,    54,    49,    49,    55,    55,    44,    68,
       5,    56,     6,    42,    49,     7,    49,    72,    12,    44,
       8,    43,    47,    49,    61,     9,    42,    44,    69,    70,
      71,    49,    44,    13,    14,    25,    49,    57,    60,    42,
      20,    21,    22,    23,    33,    42,    48,    49,    65,    66,
      62,    61,    34,    31,     6,    45,    58,    49,    10,    13,
      49,    65,    49,    65,    42,    43,    26,    27,    28,    29,
      34,    36,    37,    38,    39,    40,    11,    16,    18,    44,
      45,    49,    60,    63,    57,    35,    49,    60,    46,    34,
      34,    42,    43,    43,    64,    65,    42,    49,    66,    66,
      66,    66,    66,    19,    49,    66,    66,    66,    66,    42,
      42,    42,    62,    34,    41,    42,    49,    45,    47,    49,
      35,    65,    43,    30,    43,    47,    35,    42,    65,    65,
      65,    45,    65,    65,    64,    46,    49,    42,    49,    35,
      65,    65,    64,    43,    43,    43,    35,    46,    43,    32,
      59,    60,    43,    43,    46,    63,    63,    41,    46,    43,
      47,    49,    44,    17,    65,    44,    60,    11,    63,    46,
      62,    49,    42,    15,    65,    65,    43,    46,    46,    45,
      45,    45
};

/* YYR1[RULE-NUM] -- Symbol kind of the left-hand side of rule RULE-NUM.  */
static const yytype_int8 yyr1[] =
{
       0,    50,    51,    51,    52,    53,    53,    54,    55,    55,
      56,    56,    57,    57,    58,    59,    59,    59,    60,    60,
      60,    60,    60,    61,    61,    62,    62,    63,    63,    63,
      63,    63,    63,    63,    63,    63,    64,    64,    64,    65,
      65,    65,    65,    65,    65,    65,    65,    65,    65,    65,
      65,    65,    65,    66,    66,    66,    66,    66,    66,    66,
      66,    66,    68,    67,    69,    69,    70,    71,    72,    72,
      72
};

/* YYR2[RULE-NUM] -- Number of symbols on the right-hand side of rule RULE-NUM.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     4,     3,     3,     2,     0,    21,     2,     0,
       6,     8,     2,     0,    12,     4,     2,     0,     3,     1,
       1,     1,     6,     4,     0,     2,     0,     3,     3,     5,
       4,     7,     5,     7,     5,     5,     3,     1,     0,     3,
       3,     3,     3,     3,     3,     3,     3,     4,     3,     1,
       6,     4,     5,     1,     1,     1,     1,     1,     5,     4,
       2,     3,     0,     7,     1,     1,     3,     3,     3,     1,
       0
};


enum { YYENOMEM = -2 };

#define yyerrok         (yyerrstatus = 0)
#define yyclearin       (yychar = YYEMPTY)

#define YYACCEPT        goto yyacceptlab
#define YYABORT         goto yyabortlab
#define YYERROR         goto yyerrorlab
#define YYNOMEM         goto yyexhaustedlab


#define YYRECOVERING()  (!!yyerrstatus)

#define YYBACKUP(Token, Value)                                    \
  do                                                              \
    if (yychar == YYEMPTY)                                        \
      {                                                           \
        yychar = (Token);                                         \
        yylval = (Value);                                         \
        YYPOPSTACK (yylen);                                       \
        yystate = *yyssp;                                         \
        goto yybackup;                                            \
      }                                                           \
    else                                                          \
      {                                                           \
        yyerror (YY_("syntax error: cannot back up")); \
        YYERROR;                                                  \
      }                                                           \
  while (0)

/* Backward compatibility with an undocumented macro.
   Use YYerror or YYUNDEF. */
#define YYERRCODE YYUNDEF


/* Enable debugging if requested.  */
#if YYDEBUG

# ifndef YYFPRINTF
#  include <stdio.h> /* INFRINGES ON USER NAME SPACE */
#  define YYFPRINTF fprintf
# endif

# define YYDPRINTF(Args)                        \
do {                                            \
  if (yydebug)                                  \
    YYFPRINTF Args;                             \
} while (0)




# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)                    \
do {                                                                      \
  if (yydebug)                                                            \
    {                                                                     \
      YYFPRINTF (stderr, "%s ", Title);                                   \
      yy_symbol_print (stderr,                                            \
                  Kind, Value); \
      YYFPRINTF (stderr, "\n");                                           \
    }                                                                     \
} while (0)


/*-----------------------------------.
| Print this symbol's value on YYO.  |
`-----------------------------------*/

static void
yy_symbol_value_print (FILE *yyo,
                       yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep)
{
  FILE *yyoutput = yyo;
  YY_USE (yyoutput);
  if (!yyvaluep)
    return;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  YY_USE (yykind);
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}


/*---------------------------.
| Print this symbol on YYO.  |
`---------------------------*/

static void
yy_symbol_print (FILE *yyo,
                 yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep)
{
  YYFPRINTF (yyo, "%s %s (",
             yykind < YYNTOKENS ? "token" : "nterm", yysymbol_name (yykind));

  yy_symbol_value_print (yyo, yykind, yyvaluep);
  YYFPRINTF (yyo, ")");
}

/*------------------------------------------------------------------.
| yy_stack_print -- Print the state stack from its BOTTOM up to its |
| TOP (included).                                                   |
`------------------------------------------------------------------*/

static void
yy_stack_print (yy_state_t *yybottom, yy_state_t *yytop)
{
  YYFPRINTF (stderr, "Stack now");
  for (; yybottom <= yytop; yybottom++)
    {
      int yybot = *yybottom;
      YYFPRINTF (stderr, " %d", yybot);
    }
  YYFPRINTF (stderr, "\n");
}

# define YY_STACK_PRINT(Bottom, Top)                            \
do {                                                            \
  if (yydebug)                                                  \
    yy_stack_print ((Bottom), (Top));                           \
} while (0)


/*------------------------------------------------.
| Report that the YYRULE is going to be reduced.  |
`------------------------------------------------*/

static void
yy_reduce_print (yy_state_t *yyssp, YYSTYPE *yyvsp,
                 int yyrule)
{
  int yylno = yyrline[yyrule];
  int yynrhs = yyr2[yyrule];
  int yyi;
  YYFPRINTF (stderr, "Reducing stack by rule %d (line %d):\n",
             yyrule - 1, yylno);
  /* The symbols being reduced.  */
  for (yyi = 0; yyi < yynrhs; yyi++)
    {
      YYFPRINTF (stderr, "   $%d = ", yyi + 1);
      yy_symbol_print (stderr,
                       YY_ACCESSING_SYMBOL (+yyssp[yyi + 1 - yynrhs]),
                       &yyvsp[(yyi + 1) - (yynrhs)]);
      YYFPRINTF (stderr, "\n");
    }
}

# define YY_REDUCE_PRINT(Rule)          \
do {                                    \
  if (yydebug)                          \
    yy_reduce_print (yyssp, yyvsp, Rule); \
} while (0)

/* Nonzero means print parse trace.  It is left uninitialized so that
   multiple parsers can coexist.  */
int yydebug;
#else /* !YYDEBUG */
# define YYDPRINTF(Args) ((void) 0)
# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)
# define YY_STACK_PRINT(Bottom, Top)
# define YY_REDUCE_PRINT(Rule)
#endif /* !YYDEBUG */


/* YYINITDEPTH -- initial size of the parser's stacks.  */
#ifndef YYINITDEPTH
# define YYINITDEPTH 200
#endif

/* YYMAXDEPTH -- maximum size the stacks can grow to (effective only
   if the built-in stack extension method is used).

   Do not make this value too large; the results are undefined if
   YYSTACK_ALLOC_MAXIMUM < YYSTACK_BYTES (YYMAXDEPTH)
   evaluated with infinite-precision integer arithmetic.  */

#ifndef YYMAXDEPTH
# define YYMAXDEPTH 10000
#endif






/*-----------------------------------------------.
| Release the memory associated to this symbol.  |
`-----------------------------------------------*/

static void
yydestruct (const char *yymsg,
            yysymbol_kind_t yykind, YYSTYPE *yyvaluep)
{
  YY_USE (yyvaluep);
  if (!yymsg)
    yymsg = "Deleting";
  YY_SYMBOL_PRINT (yymsg, yykind, yyvaluep, yylocationp);

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  YY_USE (yykind);
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}


/* Lookahead token kind.  */
int yychar;

/* The semantic value of the lookahead symbol.  */
YYSTYPE yylval;
/* Number of syntax errors so far.  */
int yynerrs;




/*----------.
| yyparse.  |
`----------*/

int
yyparse (void)
{
    yy_state_fast_t yystate = 0;
    /* Number of tokens to shift before error messages enabled.  */
    int yyerrstatus = 0;

    /* Refer to the stacks through separate pointers, to allow yyoverflow
       to reallocate them elsewhere.  */

    /* Their size.  */
    YYPTRDIFF_T yystacksize = YYINITDEPTH;

    /* The state stack: array, bottom, top.  */
    yy_state_t yyssa[YYINITDEPTH];
    yy_state_t *yyss = yyssa;
    yy_state_t *yyssp = yyss;

    /* The semantic value stack: array, bottom, top.  */
    YYSTYPE yyvsa[YYINITDEPTH];
    YYSTYPE *yyvs = yyvsa;
    YYSTYPE *yyvsp = yyvs;

  int yyn;
  /* The return value of yyparse.  */
  int yyresult;
  /* Lookahead symbol kind.  */
  yysymbol_kind_t yytoken = YYSYMBOL_YYEMPTY;
  /* The variables used to return semantic value and location from the
     action routines.  */
  YYSTYPE yyval;



#define YYPOPSTACK(N)   (yyvsp -= (N), yyssp -= (N))

  /* The number of symbols on the RHS of the reduced rule.
     Keep to zero when no symbol should be popped.  */
  int yylen = 0;

  YYDPRINTF ((stderr, "Starting parse\n"));

  yychar = YYEMPTY; /* Cause a token to be read.  */

  goto yysetstate;


/*------------------------------------------------------------.
| yynewstate -- push a new state, which is found in yystate.  |
`------------------------------------------------------------*/
yynewstate:
  /* In all cases, when you get here, the value and location stacks
     have just been pushed.  So pushing a state here evens the stacks.  */
  yyssp++;


/*--------------------------------------------------------------------.
| yysetstate -- set current state (the top of the stack) to yystate.  |
`--------------------------------------------------------------------*/
yysetstate:
  YYDPRINTF ((stderr, "Entering state %d\n", yystate));
  YY_ASSERT (0 <= yystate && yystate < YYNSTATES);
  YY_IGNORE_USELESS_CAST_BEGIN
  *yyssp = YY_CAST (yy_state_t, yystate);
  YY_IGNORE_USELESS_CAST_END
  YY_STACK_PRINT (yyss, yyssp);

  if (yyss + yystacksize - 1 <= yyssp)
#if !defined yyoverflow && !defined YYSTACK_RELOCATE
    YYNOMEM;
#else
    {
      /* Get the current used size of the three stacks, in elements.  */
      YYPTRDIFF_T yysize = yyssp - yyss + 1;

# if defined yyoverflow
      {
        /* Give user a chance to reallocate the stack.  Use copies of
           these so that the &'s don't force the real ones into
           memory.  */
        yy_state_t *yyss1 = yyss;
        YYSTYPE *yyvs1 = yyvs;

        /* Each stack pointer address is followed by the size of the
           data in use in that stack, in bytes.  This used to be a
           conditional around just the two extra args, but that might
           be undefined if yyoverflow is a macro.  */
        yyoverflow (YY_("memory exhausted"),
                    &yyss1, yysize * YYSIZEOF (*yyssp),
                    &yyvs1, yysize * YYSIZEOF (*yyvsp),
                    &yystacksize);
        yyss = yyss1;
        yyvs = yyvs1;
      }
# else /* defined YYSTACK_RELOCATE */
      /* Extend the stack our own way.  */
      if (YYMAXDEPTH <= yystacksize)
        YYNOMEM;
      yystacksize *= 2;
      if (YYMAXDEPTH < yystacksize)
        yystacksize = YYMAXDEPTH;

      {
        yy_state_t *yyss1 = yyss;
        union yyalloc *yyptr =
          YY_CAST (union yyalloc *,
                   YYSTACK_ALLOC (YY_CAST (YYSIZE_T, YYSTACK_BYTES (yystacksize))));
        if (! yyptr)
          YYNOMEM;
        YYSTACK_RELOCATE (yyss_alloc, yyss);
        YYSTACK_RELOCATE (yyvs_alloc, yyvs);
#  undef YYSTACK_RELOCATE
        if (yyss1 != yyssa)
          YYSTACK_FREE (yyss1);
      }
# endif

      yyssp = yyss + yysize - 1;
      yyvsp = yyvs + yysize - 1;

      YY_IGNORE_USELESS_CAST_BEGIN
      YYDPRINTF ((stderr, "Stack size increased to %ld\n",
                  YY_CAST (long, yystacksize)));
      YY_IGNORE_USELESS_CAST_END

      if (yyss + yystacksize - 1 <= yyssp)
        YYABORT;
    }
#endif /* !defined yyoverflow && !defined YYSTACK_RELOCATE */


  if (yystate == YYFINAL)
    YYACCEPT;

  goto yybackup;


/*-----------.
| yybackup.  |
`-----------*/
yybackup:
  /* Do appropriate processing given the current state.  Read a
     lookahead token if we need one and don't already have one.  */

  /* First try to decide what to do without reference to lookahead token.  */
  yyn = yypact[yystate];
  if (yypact_value_is_default (yyn))
    goto yydefault;

  /* Not known => get a lookahead token if don't already have one.  */

  /* YYCHAR is either empty, or end-of-input, or a valid lookahead.  */
  if (yychar == YYEMPTY)
    {
      YYDPRINTF ((stderr, "Reading a token\n"));
      yychar = yylex ();
    }

  if (yychar <= YYEOF)
    {
      yychar = YYEOF;
      yytoken = YYSYMBOL_YYEOF;
      YYDPRINTF ((stderr, "Now at end of input.\n"));
    }
  else if (yychar == YYerror)
    {
      /* The scanner already issued an error message, process directly
         to error recovery.  But do not keep the error token as
         lookahead, it is too special and may lead us to an endless
         loop in error recovery. */
      yychar = YYUNDEF;
      yytoken = YYSYMBOL_YYerror;
      goto yyerrlab1;
    }
  else
    {
      yytoken = YYTRANSLATE (yychar);
      YY_SYMBOL_PRINT ("Next token is", yytoken, &yylval, &yylloc);
    }

  /* If the proper action on seeing token YYTOKEN is to reduce or to
     detect an error, take that action.  */
  yyn += yytoken;
  if (yyn < 0 || YYLAST < yyn || yycheck[yyn] != yytoken)
    goto yydefault;
  yyn = yytable[yyn];
  if (yyn <= 0)
    {
      if (yytable_value_is_error (yyn))
        goto yyerrlab;
      yyn = -yyn;
      goto yyreduce;
    }

  /* Count tokens shifted since error; after three, turn off error
     status.  */
  if (yyerrstatus)
    yyerrstatus--;

  /* Shift the lookahead token.  */
  YY_SYMBOL_PRINT ("Shifting", yytoken, &yylval, &yylloc);
  yystate = yyn;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END

  /* Discard the shifted token.  */
  yychar = YYEMPTY;
  goto yynewstate;


/*-----------------------------------------------------------.
| yydefault -- do the default action for the current state.  |
`-----------------------------------------------------------*/
yydefault:
  yyn = yydefact[yystate];
  if (yyn == 0)
    goto yyerrlab;
  goto yyreduce;


/*-----------------------------.
| yyreduce -- do a reduction.  |
`-----------------------------*/
yyreduce:
  /* yyn is the number of a rule to reduce with.  */
  yylen = yyr2[yyn];

  /* If YYLEN is nonzero, implement the default value of the action:
     '$$ = $1'.

     Otherwise, the following line sets YYVAL to garbage.
     This behavior is undocumented and Bison
     users should not rely upon it.  Assigning to YYVAL
     unconditionally makes the parser a bit smaller, and it avoids a
     GCC warning that YYVAL may be used uninitialized.  */
  yyval = yyvsp[1-yylen];


  YY_REDUCE_PRINT (yyn);
  switch (yyn)
    {
  case 2: /* Goal: ImportFunction MacroDefinitions MainClass TypeDeclarations  */
#line 67 "P1.y"
    { 
        (yyval.str) = strdup((string((yyvsp[-3].str))+" "+string((yyvsp[-1].str))+"\n"+string((yyvsp[0].str))).c_str()) ;     
        cout<<(yyval.str)<<endl; 
    }
#line 1300 "P1.tab.c"
    break;

  case 3: /* Goal: MacroDefinitions MainClass TypeDeclarations  */
#line 71 "P1.y"
                                                  { (yyval.str) = strdup((string((yyvsp[-1].str))+"\n"+string((yyvsp[0].str))).c_str()) ; cout<<(yyval.str)<<endl;}
#line 1306 "P1.tab.c"
    break;

  case 4: /* ImportFunction: IMPORT FUNCTION_IMPORT SEMICOLON  */
#line 75 "P1.y"
                                     { (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+" "+"\n").c_str()) ; }
#line 1312 "P1.tab.c"
    break;

  case 5: /* MacroDefinitions: MacroDefinitions Macro  */
#line 79 "P1.y"
                           { (yyval.str) = strdup((string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ;  }
#line 1318 "P1.tab.c"
    break;

  case 6: /* MacroDefinitions: %empty  */
#line 80 "P1.y"
       {(yyval.str) = strdup(string("").c_str()) ;}
#line 1324 "P1.tab.c"
    break;

  case 7: /* MainClass: CLASS ID LBRACE PUBLIC STATIC VOID MAIN LPAREN STRING LBRACKET RBRACKET ID RPAREN LBRACE PRINTLN LPAREN Expression RPAREN SEMICOLON RBRACE RBRACE  */
#line 84 "P1.y"
                                                                                                                                                      {(yyval.str) = strdup((string((yyvsp[-20].str))+" "+string((yyvsp[-19].str))+" "+string((yyvsp[-18].str))+" "+"\n"+string((yyvsp[-17].str))+" "+string((yyvsp[-16].str))+" "+string((yyvsp[-15].str))+" "+string((yyvsp[-14].str))+" "+string((yyvsp[-13].str))+" "+string((yyvsp[-12].str))+" "+string((yyvsp[-11].str))+" "+string((yyvsp[-10].str))+" "+string((yyvsp[-9].str))+" "+string((yyvsp[-8].str))+" "+string((yyvsp[-7].str))+" "+"\n"+string((yyvsp[-6].str))+" "+string((yyvsp[-5].str))+" "+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+"\n"+string((yyvsp[0].str))+"\n").c_str()) ; }
#line 1330 "P1.tab.c"
    break;

  case 8: /* TypeDeclarations: TypeDeclarations TypeDeclaration  */
#line 88 "P1.y"
                                     { (yyval.str) = strdup((string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ;  }
#line 1336 "P1.tab.c"
    break;

  case 9: /* TypeDeclarations: %empty  */
#line 89 "P1.y"
       {(yyval.str) = strdup(string("").c_str()) ;}
#line 1342 "P1.tab.c"
    break;

  case 10: /* TypeDeclaration: CLASS ID LBRACE TypeIdentifiers MethodDeclarations RBRACE  */
#line 93 "P1.y"
                                                              {(yyval.str) = strdup((string((yyvsp[-5].str))+" "+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+"\n"+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ; }
#line 1348 "P1.tab.c"
    break;

  case 11: /* TypeDeclaration: CLASS ID EXTENDS ID LBRACE TypeIdentifiers MethodDeclarations RBRACE  */
#line 94 "P1.y"
                                                                           {(yyval.str) = strdup((string((yyvsp[-7].str))+" "+string((yyvsp[-6].str))+" "+string((yyvsp[-5].str))+" "+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+"\n"+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ; }
#line 1354 "P1.tab.c"
    break;

  case 12: /* MethodDeclarations: MethodDeclarations MethodDeclaration  */
#line 98 "P1.y"
                                         { (yyval.str) = strdup((string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1360 "P1.tab.c"
    break;

  case 13: /* MethodDeclarations: %empty  */
#line 99 "P1.y"
       {(yyval.str) = strdup(string("").c_str()) ;}
#line 1366 "P1.tab.c"
    break;

  case 14: /* MethodDeclaration: PUBLIC Type ID LPAREN AGRUMENTS RPAREN LBRACE Statements RETURN Expression SEMICOLON RBRACE  */
#line 103 "P1.y"
                                                                                                  {(yyval.str) = strdup((string((yyvsp[-11].str))+" "+string((yyvsp[-10].str))+" "+string((yyvsp[-9].str))+" "+string((yyvsp[-8].str))+" "+string((yyvsp[-7].str))+" "+string((yyvsp[-6].str))+" "+string((yyvsp[-5].str))+" "+"\n"+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+"\n"+string((yyvsp[0].str))+"\n").c_str()) ; }
#line 1372 "P1.tab.c"
    break;

  case 15: /* AGRUMENTS: AGRUMENTS COMMA Type ID  */
#line 107 "P1.y"
                              { (yyval.str) = strdup((string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1378 "P1.tab.c"
    break;

  case 16: /* AGRUMENTS: Type ID  */
#line 108 "P1.y"
               { (yyval.str) = strdup((string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1384 "P1.tab.c"
    break;

  case 17: /* AGRUMENTS: %empty  */
#line 109 "P1.y"
       {(yyval.str) = strdup(string("").c_str()) ;}
#line 1390 "P1.tab.c"
    break;

  case 18: /* Type: INT LBRACKET RBRACKET  */
#line 113 "P1.y"
                           { (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1396 "P1.tab.c"
    break;

  case 19: /* Type: BOOLEAN  */
#line 114 "P1.y"
              { }
#line 1402 "P1.tab.c"
    break;

  case 20: /* Type: INT  */
#line 115 "P1.y"
          { }
#line 1408 "P1.tab.c"
    break;

  case 21: /* Type: ID  */
#line 116 "P1.y"
         { }
#line 1414 "P1.tab.c"
    break;

  case 22: /* Type: FUNCTION LT ID COMMA ID GT  */
#line 117 "P1.y"
                                 { (yyval.str) = strdup((string((yyvsp[-5].str))+" "+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1420 "P1.tab.c"
    break;

  case 23: /* TypeIdentifiers: TypeIdentifiers Type ID SEMICOLON  */
#line 121 "P1.y"
                                       { (yyval.str) = strdup((string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ;  }
#line 1426 "P1.tab.c"
    break;

  case 24: /* TypeIdentifiers: %empty  */
#line 122 "P1.y"
      {(yyval.str) = strdup(string("").c_str()) ;}
#line 1432 "P1.tab.c"
    break;

  case 25: /* Statements: Statements Statement  */
#line 126 "P1.y"
                          { (yyval.str) = strdup((string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1438 "P1.tab.c"
    break;

  case 26: /* Statements: %empty  */
#line 127 "P1.y"
       {(yyval.str) = strdup(string("").c_str()) ;}
#line 1444 "P1.tab.c"
    break;

  case 27: /* Statement: LBRACE Statements RBRACE  */
#line 131 "P1.y"
                              { (yyval.str) = strdup((string((yyvsp[-2].str))+" "+"\n"+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ;  }
#line 1450 "P1.tab.c"
    break;

  case 28: /* Statement: Type ID SEMICOLON  */
#line 132 "P1.y"
                        { (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ;  }
#line 1456 "P1.tab.c"
    break;

  case 29: /* Statement: PRINTLN LPAREN Expression RPAREN SEMICOLON  */
#line 133 "P1.y"
                                                 {  (yyval.str) = strdup((string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ;   }
#line 1462 "P1.tab.c"
    break;

  case 30: /* Statement: ID ASSIGN Expression SEMICOLON  */
#line 135 "P1.y"
            { 
                    string s ; 
                if(macro_time)
                {
                     if(m_arguments[curMacro].find(string((yyvsp[-3].str)))!=m_arguments[curMacro].end()) 
                    {
                        s=m_arguments[curMacro][string((yyvsp[-3].str))];
                    }
                    else s=string((yyvsp[-3].str)); 
                }
                else s=string((yyvsp[-3].str)); 
                (yyval.str) = strdup((s+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ; 

            }
#line 1481 "P1.tab.c"
    break;

  case 31: /* Statement: ID LBRACKET Expression RBRACKET ASSIGN Expression SEMICOLON  */
#line 150 "P1.y"
            { 
                    string s ; 
                if(macro_time)
                {
                    if(m_arguments[curMacro].find(string((yyvsp[-6].str)))!=m_arguments[curMacro].end()) 
                    {
                        s=m_arguments[curMacro][string((yyvsp[-6].str))];
                    }
                    else s=string((yyvsp[-6].str)); 
                }
                else  s=string((yyvsp[-6].str));  
               { (yyval.str) = strdup((s+" "+string((yyvsp[-5].str))+" "+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))+"\n").c_str()) ;  } 

            }
#line 1500 "P1.tab.c"
    break;

  case 32: /* Statement: IF LPAREN Expression RPAREN Statement  */
#line 164 "P1.y"
                                             { (yyval.str) = strdup((string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+"\n"+string((yyvsp[0].str))+"\n").c_str()) ;  }
#line 1506 "P1.tab.c"
    break;

  case 33: /* Statement: IF LPAREN Expression RPAREN Statement ELSE Statement  */
#line 165 "P1.y"
                                                            { (yyval.str) = strdup((string((yyvsp[-6].str))+" "+string((yyvsp[-5].str))+" "+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+"\n"+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+"\n"+string((yyvsp[0].str))).c_str()) ;  }
#line 1512 "P1.tab.c"
    break;

  case 34: /* Statement: WHILE LPAREN Expression RPAREN Statement  */
#line 166 "P1.y"
                                                { (yyval.str) = strdup((string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+"\n"+string((yyvsp[0].str))).c_str()) ;  }
#line 1518 "P1.tab.c"
    break;

  case 35: /* Statement: ID LPAREN Expressions RPAREN SEMICOLON  */
#line 168 "P1.y"
    {  
        
        vector<string>v_arguments = arg_handler(string((yyvsp[-2].str)));  
        // cout<<v_arguments.size()<<endl;
        if(m_statement.find(string((yyvsp[-4].str)))==m_statement.end())
        {
            yyerror(""); 
        }
        string exp  = m_statement[string((yyvsp[-4].str))]; 
        // cout<<curMacro<<" "<<exp<<endl<<endl;
        // cout<<curMacro<<" "<<m_expression[curMacro]<<endl<<endl;
        // cout<<133<<m_statement[curMacro]<<endl; 
        // cout<<m_statement.size()<<endl;
        // for(auto p :m_statement) cout<<p.first<<" "<<p.second<<endl<<endl; 
        // for(auto p :m_expression) cout<<p.first<<" "<<p.second<<endl<<endl; 
        int n = exp.size();
        string final;
        for(int i=0;i<n;)
        {
            if(exp[i]=='@')
            {
                int j = i+1;
                while(j<n)
                {
                    if(exp[j]-'0'>=0 && exp[j]-'0'<=9)
                    {
                        j++;
                    }
                    else break;
                }
                string s(exp.begin()+i+1,exp.begin()+j);
                int num = stoi(s);
                i=j;
                final = final + v_arguments[num-1]+" ";

            }
            else { final+=exp[i]; i++; } 

        }
        (yyval.str)=strdup(string(final).c_str());
        // cout<<final<<endl;

    }
#line 1566 "P1.tab.c"
    break;

  case 36: /* Expressions: Expressions COMMA Expression  */
#line 214 "P1.y"
                                  {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1572 "P1.tab.c"
    break;

  case 37: /* Expressions: Expression  */
#line 215 "P1.y"
                 {  (yyval.str) = (yyvsp[0].str); }
#line 1578 "P1.tab.c"
    break;

  case 38: /* Expressions: %empty  */
#line 216 "P1.y"
      {(yyval.str) = strdup(string("").c_str()) ;}
#line 1584 "P1.tab.c"
    break;

  case 39: /* Expression: PrimaryExpression AND PrimaryExpression  */
#line 222 "P1.y"
                                            {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1590 "P1.tab.c"
    break;

  case 40: /* Expression: PrimaryExpression OR PrimaryExpression  */
#line 223 "P1.y"
                                             {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1596 "P1.tab.c"
    break;

  case 41: /* Expression: PrimaryExpression NEQ PrimaryExpression  */
#line 224 "P1.y"
                                              {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1602 "P1.tab.c"
    break;

  case 42: /* Expression: PrimaryExpression LEQ PrimaryExpression  */
#line 225 "P1.y"
                                              {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1608 "P1.tab.c"
    break;

  case 43: /* Expression: PrimaryExpression PLUS PrimaryExpression  */
#line 226 "P1.y"
                                               {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1614 "P1.tab.c"
    break;

  case 44: /* Expression: PrimaryExpression MINUS PrimaryExpression  */
#line 227 "P1.y"
                                                {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1620 "P1.tab.c"
    break;

  case 45: /* Expression: PrimaryExpression MULT PrimaryExpression  */
#line 228 "P1.y"
                                              {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1626 "P1.tab.c"
    break;

  case 46: /* Expression: PrimaryExpression DIV PrimaryExpression  */
#line 229 "P1.y"
                                              {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1632 "P1.tab.c"
    break;

  case 47: /* Expression: PrimaryExpression LBRACKET PrimaryExpression RBRACKET  */
#line 230 "P1.y"
                                                            {  (yyval.str) = strdup((string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+string((yyvsp[0].str))).c_str()) ;  }
#line 1638 "P1.tab.c"
    break;

  case 48: /* Expression: PrimaryExpression DOT LENGTH  */
#line 231 "P1.y"
                                   {  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1644 "P1.tab.c"
    break;

  case 49: /* Expression: PrimaryExpression  */
#line 232 "P1.y"
                        {  (yyval.str)=(yyvsp[0].str);}
#line 1650 "P1.tab.c"
    break;

  case 50: /* Expression: PrimaryExpression DOT ID LPAREN Expressions RPAREN  */
#line 233 "P1.y"
                                                         { (yyval.str) = strdup((string((yyvsp[-5].str))+" "+string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1656 "P1.tab.c"
    break;

  case 51: /* Expression: ID LPAREN Expressions RPAREN  */
#line 235 "P1.y"
    {  
        
        vector<string>v_arguments = arg_handler(string((yyvsp[-1].str))); 
        if(m_expression.find(string((yyvsp[-3].str)))==m_expression.end())
        {
            yyerror("id=statement_error"); 
        }
        string exp  = m_expression[string((yyvsp[-3].str))]; 
        int n = exp.size();
        string final;
        for(int i=0;i<n;)
        {
            if(exp[i]=='@')
            {
                int j = i+1;
                while(j<n)
                {
                    if(exp[j]-'0'>=0 && exp[j]-'0'<=9)
                    {
                        j++;
                    }
                    else break;
                }
                string s(exp.begin()+i+1,exp.begin()+j);
                int num = stoi(s);
                i=j;
                final = final +" ( "+v_arguments[num-1]+" )"+ " "; 

            }
            else { final+=exp[i]; i++; }
        }
        (yyval.str)=strdup(string(final).c_str());
        // cout<<final<<endl;

    }
#line 1696 "P1.tab.c"
    break;

  case 52: /* Expression: LPAREN ID RPAREN ARROW Expression  */
#line 271 "P1.y"
                                        {  (yyval.str) = strdup((string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ; }
#line 1702 "P1.tab.c"
    break;

  case 53: /* PrimaryExpression: NUM  */
#line 275 "P1.y"
        {  (yyval.str)=(yyvsp[0].str);}
#line 1708 "P1.tab.c"
    break;

  case 54: /* PrimaryExpression: TRUE  */
#line 276 "P1.y"
           { (yyval.str)=(yyvsp[0].str);}
#line 1714 "P1.tab.c"
    break;

  case 55: /* PrimaryExpression: FALSE  */
#line 277 "P1.y"
            {(yyval.str)=(yyvsp[0].str); }
#line 1720 "P1.tab.c"
    break;

  case 56: /* PrimaryExpression: ID  */
#line 278 "P1.y"
         { 
            if(macro_time)
            {
                if(m_arguments[curMacro].find(string((yyvsp[0].str)))!=m_arguments[curMacro].end()) 
                {
                    (yyval.str) = strdup((m_arguments[curMacro][string((yyvsp[0].str))]).c_str()) ; 
                }
                else (yyval.str)=(yyvsp[0].str);
            }
            else (yyval.str)=(yyvsp[0].str);
         }
#line 1736 "P1.tab.c"
    break;

  case 57: /* PrimaryExpression: THIS  */
#line 289 "P1.y"
           { (yyval.str)=(yyvsp[0].str) ;}
#line 1742 "P1.tab.c"
    break;

  case 58: /* PrimaryExpression: NEW INT LBRACKET Expression RBRACKET  */
#line 290 "P1.y"
                                            {  (yyval.str) = strdup((string((yyvsp[-4].str))+" "+string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ; }
#line 1748 "P1.tab.c"
    break;

  case 59: /* PrimaryExpression: NEW ID LPAREN RPAREN  */
#line 291 "P1.y"
                           { (yyval.str) = strdup((string((yyvsp[-3].str))+" "+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1754 "P1.tab.c"
    break;

  case 60: /* PrimaryExpression: NOT Expression  */
#line 292 "P1.y"
                     { (yyval.str) = strdup((string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1760 "P1.tab.c"
    break;

  case 61: /* PrimaryExpression: LPAREN Expression RPAREN  */
#line 293 "P1.y"
                               { (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1766 "P1.tab.c"
    break;

  case 62: /* $@1: %empty  */
#line 297 "P1.y"
             { curMacro=string((yyvsp[0].str));  macro_time =1; }
#line 1772 "P1.tab.c"
    break;

  case 63: /* Macro: DEFINE ID $@1 LPAREN Identifiers RPAREN MacroDefinition  */
#line 297 "P1.y"
                                                                                                {(yyval.str) = strdup((string((yyvsp[-6].str))+" "+string((yyvsp[-5].str))+" "+string((yyvsp[-3].str))+"\n"+string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+"\n"+string((yyvsp[0].str))).c_str()) ; }
#line 1778 "P1.tab.c"
    break;

  case 64: /* MacroDefinition: MacroDefExpression  */
#line 302 "P1.y"
                       {  (yyval.str)=(yyvsp[0].str);}
#line 1784 "P1.tab.c"
    break;

  case 65: /* MacroDefinition: MacroDefStatement  */
#line 303 "P1.y"
                        {  (yyval.str)=(yyvsp[0].str);}
#line 1790 "P1.tab.c"
    break;

  case 66: /* MacroDefStatement: LBRACE Statements RBRACE  */
#line 307 "P1.y"
                             { macro_time=0; m_statement[curMacro]=string((yyvsp[-1].str));  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;    }
#line 1796 "P1.tab.c"
    break;

  case 67: /* MacroDefExpression: LPAREN Expression RPAREN  */
#line 311 "P1.y"
                              {   macro_time=0;m_expression[curMacro]=string((yyvsp[-1].str));  (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;       }
#line 1802 "P1.tab.c"
    break;

  case 68: /* Identifiers: Identifiers COMMA ID  */
#line 318 "P1.y"
                         { arg_counter++;  m_arguments[curMacro][string((yyvsp[0].str))]="@"+to_string(arg_counter);   (yyval.str) = strdup((string((yyvsp[-2].str))+" "+string((yyvsp[-1].str))+" "+string((yyvsp[0].str))).c_str()) ;  }
#line 1808 "P1.tab.c"
    break;

  case 69: /* Identifiers: ID  */
#line 319 "P1.y"
         { 
            
            arg_counter=1; 
            m_arguments[curMacro][string((yyvsp[0].str))]="@"+to_string(arg_counter);   
            (yyval.str)=strdup(string((yyvsp[0].str)).c_str()) ;  
            
        }
#line 1820 "P1.tab.c"
    break;

  case 70: /* Identifiers: %empty  */
#line 326 "P1.y"
     { (yyval.str) = strdup(string("").c_str()) ;}
#line 1826 "P1.tab.c"
    break;


#line 1830 "P1.tab.c"

      default: break;
    }
  /* User semantic actions sometimes alter yychar, and that requires
     that yytoken be updated with the new translation.  We take the
     approach of translating immediately before every use of yytoken.
     One alternative is translating here after every semantic action,
     but that translation would be missed if the semantic action invokes
     YYABORT, YYACCEPT, or YYERROR immediately after altering yychar or
     if it invokes YYBACKUP.  In the case of YYABORT or YYACCEPT, an
     incorrect destructor might then be invoked immediately.  In the
     case of YYERROR or YYBACKUP, subsequent parser actions might lead
     to an incorrect destructor call or verbose syntax error message
     before the lookahead is translated.  */
  YY_SYMBOL_PRINT ("-> $$ =", YY_CAST (yysymbol_kind_t, yyr1[yyn]), &yyval, &yyloc);

  YYPOPSTACK (yylen);
  yylen = 0;

  *++yyvsp = yyval;

  /* Now 'shift' the result of the reduction.  Determine what state
     that goes to, based on the state we popped back to and the rule
     number reduced by.  */
  {
    const int yylhs = yyr1[yyn] - YYNTOKENS;
    const int yyi = yypgoto[yylhs] + *yyssp;
    yystate = (0 <= yyi && yyi <= YYLAST && yycheck[yyi] == *yyssp
               ? yytable[yyi]
               : yydefgoto[yylhs]);
  }

  goto yynewstate;


/*--------------------------------------.
| yyerrlab -- here on detecting error.  |
`--------------------------------------*/
yyerrlab:
  /* Make sure we have latest lookahead translation.  See comments at
     user semantic actions for why this is necessary.  */
  yytoken = yychar == YYEMPTY ? YYSYMBOL_YYEMPTY : YYTRANSLATE (yychar);
  /* If not already recovering from an error, report this error.  */
  if (!yyerrstatus)
    {
      ++yynerrs;
      yyerror (YY_("syntax error"));
    }

  if (yyerrstatus == 3)
    {
      /* If just tried and failed to reuse lookahead token after an
         error, discard it.  */

      if (yychar <= YYEOF)
        {
          /* Return failure if at end of input.  */
          if (yychar == YYEOF)
            YYABORT;
        }
      else
        {
          yydestruct ("Error: discarding",
                      yytoken, &yylval);
          yychar = YYEMPTY;
        }
    }

  /* Else will try to reuse lookahead token after shifting the error
     token.  */
  goto yyerrlab1;


/*---------------------------------------------------.
| yyerrorlab -- error raised explicitly by YYERROR.  |
`---------------------------------------------------*/
yyerrorlab:
  /* Pacify compilers when the user code never invokes YYERROR and the
     label yyerrorlab therefore never appears in user code.  */
  if (0)
    YYERROR;
  ++yynerrs;

  /* Do not reclaim the symbols of the rule whose action triggered
     this YYERROR.  */
  YYPOPSTACK (yylen);
  yylen = 0;
  YY_STACK_PRINT (yyss, yyssp);
  yystate = *yyssp;
  goto yyerrlab1;


/*-------------------------------------------------------------.
| yyerrlab1 -- common code for both syntax error and YYERROR.  |
`-------------------------------------------------------------*/
yyerrlab1:
  yyerrstatus = 3;      /* Each real token shifted decrements this.  */

  /* Pop stack until we find a state that shifts the error token.  */
  for (;;)
    {
      yyn = yypact[yystate];
      if (!yypact_value_is_default (yyn))
        {
          yyn += YYSYMBOL_YYerror;
          if (0 <= yyn && yyn <= YYLAST && yycheck[yyn] == YYSYMBOL_YYerror)
            {
              yyn = yytable[yyn];
              if (0 < yyn)
                break;
            }
        }

      /* Pop the current state because it cannot handle the error token.  */
      if (yyssp == yyss)
        YYABORT;


      yydestruct ("Error: popping",
                  YY_ACCESSING_SYMBOL (yystate), yyvsp);
      YYPOPSTACK (1);
      yystate = *yyssp;
      YY_STACK_PRINT (yyss, yyssp);
    }

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END


  /* Shift the error token.  */
  YY_SYMBOL_PRINT ("Shifting", YY_ACCESSING_SYMBOL (yyn), yyvsp, yylsp);

  yystate = yyn;
  goto yynewstate;


/*-------------------------------------.
| yyacceptlab -- YYACCEPT comes here.  |
`-------------------------------------*/
yyacceptlab:
  yyresult = 0;
  goto yyreturnlab;


/*-----------------------------------.
| yyabortlab -- YYABORT comes here.  |
`-----------------------------------*/
yyabortlab:
  yyresult = 1;
  goto yyreturnlab;


/*-----------------------------------------------------------.
| yyexhaustedlab -- YYNOMEM (memory exhaustion) comes here.  |
`-----------------------------------------------------------*/
yyexhaustedlab:
  yyerror (YY_("memory exhausted"));
  yyresult = 2;
  goto yyreturnlab;


/*----------------------------------------------------------.
| yyreturnlab -- parsing is finished, clean up and return.  |
`----------------------------------------------------------*/
yyreturnlab:
  if (yychar != YYEMPTY)
    {
      /* Make sure we have latest lookahead translation.  See comments at
         user semantic actions for why this is necessary.  */
      yytoken = YYTRANSLATE (yychar);
      yydestruct ("Cleanup: discarding lookahead",
                  yytoken, &yylval);
    }
  /* Do not reclaim the symbols of the rule whose action triggered
     this YYABORT or YYACCEPT.  */
  YYPOPSTACK (yylen);
  YY_STACK_PRINT (yyss, yyssp);
  while (yyssp != yyss)
    {
      yydestruct ("Cleanup: popping",
                  YY_ACCESSING_SYMBOL (+*yyssp), yyvsp);
      YYPOPSTACK (1);
    }
#ifndef yyoverflow
  if (yyss != yyssa)
    YYSTACK_FREE (yyss);
#endif

  return yyresult;
}

#line 328 "P1.y"

extern int yydebug;
void yyerror(const char *s) {
    printf("// Failed to parse macrojava code.");
    
    exit(1);
}
int main(void) {
    // yydebug =1;
    yyparse();
}
