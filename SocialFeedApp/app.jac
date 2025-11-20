
cl import from "@jac-client/utils" {
    Router,
    Routes,
    Route,
    Navigate
}

cl import from .Navigation { Navigation }
cl import from .auth { LoginPage, SignupPage }
# cl import from .pages { FeedPage ,MyPostsPage}


cl def app() -> any {
    return <Router>
        <Navigation />
        <Routes>
            # <Route path="/" element={<FeedPage />} />
            <Route path="/login" element={<LoginPage />} />
            <Route path="/signup" element={<SignupPage />} />
            # <Route path="/feed" element={<FeedPage />} />
            # <Route path="/myposts" element={<MyPostsPage />} />
        </Routes>
    </Router>;
}
