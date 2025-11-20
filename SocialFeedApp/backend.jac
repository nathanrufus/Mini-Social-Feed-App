import datetime;


node User {
    has username: str;
}
node Post {
    has content: str;
    has likes: int = 0;
    has created_at: str = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S");
}
edge like{}

walker create_post {
    has content: str;
     obj __specs__ {
        static has auth: bool = False;
    }
    can run with User entry {
        new_post = here ++> Post(content=self.content);
        report new_post;
    }
}
walker read_posts {
    can run with root entry {
        visit [-->(`?Post)];
    }

    can grab_posts with Post entry {
        report here;
    }
}
walker like_post {
    can run with Post entry {
        current_user = [root-->(`?User)][0];

        # Check if user already liked
        existing = [current_user ->:like:-> here];
        if existing.length > 0 {
            report "already_liked";
            return;
        }

        # Create like edge
        current_user +>:like:+> here;

        # Increment like count
        here.likes += 1;

        report here;
    }
}
walker unlike_post {
    can run with Post entry {
        current_user = [root-->(`?User)][0];

        like_edge = [edge current_user ->:like:-> here];

        if like_edge.length == 0 {
            report "not_liked";
            return;
        }

        # Delete like edge
        del like_edge[0];

        # Decrement counter
        if here.likes > 0 {
            here.likes -= 1;
        }

        report here;
    }
}
walker delete_post {
    can run with Post entry {
        current_user = [root-->(`?User)][0];

        # Check if user created post
        creator = [here<--(`?User)];
        if creator.length == 0 or creator[0] != current_user {
            report "not_authorized";
            return;
        }

        # delete all like edges
       likes = [here <-:like:->];
        for l in likes {
            del l;
        }

        # delete post node
        del self;
        report "deleted";
    }
}
walker get_post {
    can run with Post entry {
        author = [here<--(`?User)][0];

        likers = [here <-:like:->];

        info = {
            "id": jid(here),
            "content": here.content,
            "likes": here.likes,
            "created_at": str(here.created_at),
            "author": author.username,
            "likers": [i.username for i in likers]
        };

        report info;
    }
}
walker read_user_posts {
    has username: str;

    can run with `root entry {
        user = [root-->(`?User) ](?username == self.username);
        if user.length == 0 {
            report [];
            return;
        }

        posts = [user[0] -->(`?Post)];
        report posts;
    }
}
walker get_feed {
    can run with root entry {
        posts = [root-->(`?Post)];
        report posts;
    }
}