/* Requires ntvcm with RSS support. Press a key to quit. */
#include <stdio.h>

#define COLUMNS 80
#define ITEMS_SHOWN_BEFORE_RELOAD 200  /* 200 * 10 seconds average = ~30 minutes */

char * g_feeds[] =
{
    "https://rss.nytimes.com/services/xml/rss/nyt/World.xml",
    "https://www.theguardian.com/world/rss",
    "https://feeds.washingtonpost.com/rss/world",
    "https://feeds.npr.org/1001/rss.xml",
    "https://news.google.com/rss/search?q=site:www.cnn.com+when:1d&hl=en-US&gl=US&ceid=US:en",
    "https://news.google.com/rss/search?q=site:www.seattletimes.com+when:1d&hl=en-US&gl=US&ceid=US:en",
    "https://news.google.com/rss/search?q=site:www.ms.now+when:1d&hl=en-US&gl=US&ceid=US:en",
    0, /* mark the end of the list */
};

char g_rss_item[ 2048 ]; /* set to the bdos DMA address for storing an RSS item */
int g_sleep = 1;

void bdos_sleep( ms ) unsigned int ms;
{
    bdos( 181, ms );
} /*bdos_sleep*/

int bdos_feed_load_rss( pfeeds ) char * pfeeds[];
{
    return bdoshl( 182, pfeeds );
} /*bdos_feed_load_rss*/

int bdos_item_load_rss( item ) int item;
{
    bdos( 26, g_rss_item ); /* set dma address */
    return bdos( 183, item );
} /*bdos_item_load_rss*/

int bdos_kbhit()
{
    return bdos( 6, 0xff );
} /*bdos_kbhit*/

void print_char( c ) int c;
{
    if ( bdos_kbhit() )
        exit( 0 );
    putchar( c );
    if ( g_sleep )
        bdos_sleep( 33 );
} /*print_char*/

void slow_print( p ) char * p;
{
    int used = 0;
    int len, c;
    char * end;

    while ( *p )
    {
        /* Treat runs of whitespace in the feed as one word separator. */
        while ( *p && ( *p & 255 ) <= ' ' )
            p++;

        /* Count only printable ASCII, but advance over every input byte. */
        len = 0;
        end = p;
        while ( ( *end & 255 ) > ' ' )
        {
            if ( ( *end & 255 ) < 127 )
                len++;
            end++;
        }

        if ( used && len )
        {
            if ( used + 1 + len > COLUMNS )
            {
                putchar( '\n' );
                used = 0;
            }
            else
            {
                print_char( ' ' );
                used++;
            }
        }

        while ( p < end )
        {
            c = *p++ & 255;
            if ( c >= 127 )
                continue;
            /* Split a long URL only when another character needs space. */
            if ( used == COLUMNS )
            {
                putchar( '\n' );
                used = 0;
            }
            print_char( c );
            used++;
        }
    }
    putchar( '\n' );
} /*slow_print*/

int main( argc, argv ) int argc; char * argv[];
{
    int count, ok, i, j, shown;
    int feed_len, title_len;
    char * ptitle, * pdescription;

    if ( argc > 1 )
        g_sleep = 0;

    shown = ITEMS_SHOWN_BEFORE_RELOAD;

    do
    {
        if ( shown >= ITEMS_SHOWN_BEFORE_RELOAD )
        {
            shown = 0;
            puts( "<loading rss feeds>" );
            count = bdos_feed_load_rss( g_feeds );

            if ( 0 == count )
            {
                puts( "no rss results" );
                exit( 1 );
            }
        }

        for ( i = 0; i < count && shown < ITEMS_SHOWN_BEFORE_RELOAD; i++ )
        {
            ok = bdos_item_load_rss( i );
            if ( ok )
            {
                shown++;
                feed_len = strlen( g_rss_item );
                ptitle = g_rss_item + feed_len + 1;
                title_len = strlen( ptitle );
                pdescription = ptitle + title_len + 1;
                slow_print( g_rss_item );
                slow_print( ptitle );
                if ( *pdescription )
                    slow_print( pdescription );
                putchar( '\n' );

                /* sleep for 2 seconds. exit if any key is pressed */

                for ( j = 0; g_sleep && j < 20; j++ )
                {
                    if ( bdos_kbhit() )
                        exit( 0 );
                    bdos_sleep( 100 );
                }
            }
        }
    } while ( 1 );

    return 0;
} /*main*/
