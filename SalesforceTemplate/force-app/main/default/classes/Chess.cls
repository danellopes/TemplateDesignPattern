public class Chess extends Game {
    private Integer turn = 0;
    private Integer maxTurns = 10;

    public Chess() {
        super(2);
    }

    public override void start() {
        System.debug('Starting a game of Chess with ' + this.numberOfPlayers + ' players.');
    }

    public override void takeTurn() {
        System.debug('Turn ' + (this.turn++) + ' taken by player ' + this.currentPlayer);
        this.currentPlayer = Math.mod(this.currentPlayer + 1, this.numberOfPlayers);
    }

    public override Integer getWinner() {
        return currentPlayer;
    }

    public override Boolean endMatch() {
        return this.turn >= this.maxTurns;
    }
}