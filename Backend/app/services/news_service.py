import feedparser
from app.services.ai_service import summarize_news

def fetch_live_news():
    """
    Fetch political news from Tamil OneIndia RSS feed
    """
    try:
        url = "https://tamil.oneindia.com/rss/feeds/tamil-news-fb.xml"
        feed = feedparser.parse(url)

        news = []
        for entry in feed.entries:
            news.append({
                "title": entry.get("title", "No Title"),
                "category": "Politics",
                "content": entry.get("summary", "")
            })

        return news

    except Exception as e:
        print("Error fetching news:", e)
        return []


def fetch_and_summarize_news():
    """
    Summarize each news item using AI
    """
    news_list = fetch_live_news()
    summarized_news = []

    for item in news_list:
        try:
            content = item.get("content", "")
            summary = summarize_news(content) if content else "No content to summarize."

            summarized_news.append({
                "title": item.get("title", "No Title"),
                "category": item.get("category", "Politics"),
                "summary": summary
            })

        except Exception as e:
            print("Error summarizing news:", e)
            summarized_news.append({
                "title": item.get("title", "No Title"),
                "category": item.get("category", "Politics"),
                "summary": "AI summary failed."
            })

    return summarized_news
