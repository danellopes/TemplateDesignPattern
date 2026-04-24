public abstract class Game {
    public void run()
    {
        start();

        while (!this.haveWinner) {
            takeTurn();
        }

        System.debug('Player ' + this.winner + ' wins!');
    }

    protected Integer currentPlayer;
    protected final Integer numberOfPlayers;
    
    public Game(Integer numberOfPlayers) {
        this.numberOfPlayers = numberOfPlayers;
        this.currentPlayer = 0;
    }

    public abstract void start();
    public abstract void takeTurn();
    
    protected Boolean haveWinner { 
        get {
            return endMatch();
        }
    }

    public abstract Boolean endMatch();

    protected Integer winner { 
        get {
            return this.getWinner();
        }
    }

    public abstract Integer getWinner();
}