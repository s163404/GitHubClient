    //
//  ContentView.swift
//  GitHubClient
//
//  Created by コウスケ on 2026/08/11.
//

import SwiftUI

struct RepoListView: View {
    @State var store: ReposStore
    
    var body: some View {
        NavigationStack {
            Group {
                switch store.state {
                case .loading:
                    ProgressView("loading...")
                case let .loaded(repos):
                    List(repos) { repo in
                        NavigationLink(value: repo) {
                            RepoRaw(repo: repo)
                        }
                    }
                case .failed:
                    VStack {
                        Text("Failed to load repositories")
                        Button(
                            action: {
                                Task {
                                    // リトライボタンをタップしたときに再度リクエストを投げる
                                    await store.send(.onRetryButtonTapped)
                                }
                            }, label: {
                                Text("Retry")
                            }
                        )
                        .padding()
                    }
                }
            }
            .navigationTitle("Repositories")
            .navigationDestination(for: Repo.self) { repo in
                RepoDetailView(repo: repo)
            }
        }
        .task {
            await store.send(.onAppear)
        }
    }
}



#Preview {
    RepoListView(
        store: ReposStore(
            apiClient: MockRepoAPIClient(
                getRepos: { [.mock1, .mock2, .mock3, .mock4, .mock5] }
            )
        )
    )
}

#Preview("Loading") {
    RepoListView(
        store: ReposStore(
            apiClient: MockRepoAPIClient(
                getRepos: { try await Task.never() }
            )
        )
    )
}
